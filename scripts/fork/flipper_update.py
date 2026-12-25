#!/usr/bin/env python3
"""Keep a USB-connected Flipper on the latest release of this fork.

    flipper_update.py check      find, download and copy over a new release
    flipper_update.py install    install the release that is waiting on the Flipper
    flipper_update.py verify     compare every file on the card with the release it runs
    flipper_update.py repair     the same, and send the files that are wrong
    flipper_update.py status     show what is installed, waiting and skipped
    flipper_update.py auto-on    let `check` install releases without asking
    flipper_update.py auto-off   ask before every install again
    flipper_update.py setup      run `check` every five minutes on this Mac
    flipper_update.py remove     stop doing that

It only talks to the Flipper through flipctl. A release is offered once: if you go back to
an older firmware afterwards, you stay there until a newer release comes out.

If the card holds a release that was checked file by file, the next one is a quick update: it
sends the firmware and only the files that changed, and checks only those. A file that you
changed or that got damaged stays that way until `repair` or the next full update. Whenever
something doesn't fit, everything is sent, installed and checked.

Installing without asking is off until you turn it on. It tries each release once, and turns
itself off if an install fails or leaves wrong files on the card.
"""

import argparse
import fcntl
import gzip
import hashlib
import json
import os
import pathlib
import plistlib
import pty
import re
import select
import shutil
import subprocess
import sys
import tarfile
import time
import urllib.error
import urllib.request

REPO = "MrFruitDude/Momentum-Firmware"
LATEST = f"https://github.com/{REPO}/releases/latest/download/"
HOME = pathlib.Path.home()
DATA = HOME / "Library/Application Support/flipper-update"
FLIPCTL = HOME / ".cargo/bin/flipctl"
LABEL = "com.simon.flipper-update"
PLIST = HOME / "Library/LaunchAgents" / f"{LABEL}.plist"
VERSION = re.compile(r"mntm-f\d{3,}")
MAX_SIZE = 64 * 1024 * 1024
MIN_BATTERY = 50
KEEP_ON_CARD = 2
MANIFEST = "/ext/Manifest"
QUICK = "-quick"
# flipctl stops a command after 50 seconds, and the Flipper unpacks this much well before that.
MAX_UNPACK = 4 * 1024 * 1024
# Creating a file takes the Flipper at most as long as unpacking this much.
FILE_SIZE = 8 * 1024
# Starting flipctl takes about as long as the Flipper needs to hash this much.
CALL_SIZE = 330_000


class Wait(Exception):
    """Not now. Try again on the next check."""


class Busy(Wait):
    """Another program is using the Flipper."""


class Unreachable(Wait):
    """flipctl could not talk to the Flipper, so nothing is known about its files."""


class Problem(Exception):
    """Something is wrong and a person should know."""


class SendAll(Exception):
    """A quick update isn't safe here."""


# Flipper


def flipctl(*args, timeout=600):
    try:
        run = subprocess.run(
            [str(FLIPCTL), "--json", *args],
            capture_output=True,
            text=True,
            timeout=timeout,
        )
    except subprocess.TimeoutExpired:
        raise Unreachable(f"flipctl {args[0]} took too long")
    if run.returncode:
        reason = (run.stderr or run.stdout).strip() or f"flipctl {args[0]} failed"
        raise (Unreachable if run.returncode == 3 else Wait)(reason)
    return json.loads(run.stdout) if run.stdout.strip() else None


def attempt(*args):
    """Like flipctl, but None if the Flipper says no, for example because a file is missing."""
    try:
        return flipctl(*args)
    except Unreachable:
        raise
    except Wait:
        return None


def connected():
    return len(flipctl("ports", timeout=20)) == 1


def ready(status):
    """Raise Wait unless the Flipper can take an update right now."""
    if status["firmware"]["fork"] != "Momentum":
        raise Wait("the Flipper isn't running Momentum")
    no_app(status)
    if int(status["battery"]["percent"]) < MIN_BATTERY:
        raise Wait(f"the battery is below {MIN_BATTERY}%")


def no_app(status):
    if status["app"]:
        raise Wait("an app is open on the Flipper")


def runs(status, release):
    commit = status["firmware"]["commit"].lower()
    return len(commit) >= 7 and release["commit"].startswith(commit)


# Release


def parse_release(raw):
    release = json.loads(raw)
    version = release["version"]
    if not VERSION.fullmatch(version):
        raise Problem(f"unexpected version {version!r}")
    if release["package"] != f"flipper-z-f7-update-{version}.tgz":
        raise Problem(f"unexpected package name {release['package']!r}")
    if not re.fullmatch(r"[0-9a-f]{40}", release["commit"]):
        raise Problem("the release has no valid commit")
    if not re.fullmatch(r"[0-9a-f]{64}", release["sha256"]):
        raise Problem("the release has no valid checksum")
    if not 0 < release["size"] <= MAX_SIZE:
        raise Problem("the release has an unexpected size")
    return release


def fetch(name, limit):
    try:
        with urllib.request.urlopen(LATEST + name, timeout=60) as reply:
            data = reply.read(limit + 1)
    except urllib.error.HTTPError as error:
        raise Wait(f"GitHub answered {error.code} for {name}")
    except OSError as error:
        raise Wait(f"could not reach GitHub: {error}")
    if len(data) > limit:
        raise Problem(f"{name} is larger than expected")
    return data


def package_folder(release):
    return f"f7-update-{release['version']}"


def download(release):
    """Return a local folder with the checked, unpacked package."""
    folder = DATA / "packages" / package_folder(release)
    if folder.is_dir():
        return folder
    data = fetch(release["package"], release["size"])
    if (
        len(data) != release["size"]
        or hashlib.sha256(data).hexdigest() != release["sha256"]
    ):
        # A release published between the two downloads looks like this too.
        raise Wait(f"{release['package']} does not match its checksum")
    partial = folder.with_name(folder.name + ".partial")
    shutil.rmtree(partial, ignore_errors=True)
    partial.mkdir(parents=True)
    archive_path = partial.with_suffix(".tgz")
    archive_path.write_bytes(data)
    try:
        unpack(archive_path, folder.name, partial)
    finally:
        archive_path.unlink()
    partial.rename(folder)
    return folder


def unpack(archive_path, top, target):
    with tarfile.open(archive_path) as archive:
        for member in archive:
            parts = pathlib.PurePosixPath(member.name).parts
            if member.isdir() and parts == (top,):
                continue
            if (
                not member.isfile()
                or len(parts) != 2
                or parts[0] != top
                or parts[1] == ".."
            ):
                raise Problem(f"unexpected entry in the package: {member.name}")
            with open(target / parts[1], "wb") as out:
                shutil.copyfileobj(archive.extractfile(member), out)
    if not (target / "update.fuf").is_file():
        raise Problem("the package has no update.fuf")


# Card


def card_folder(state):
    quick = QUICK if "quick" in state else ""
    return f"/ext/update/{package_folder(state['waiting'])}{quick}"


def card_md5s(path):
    """Map a file, or every file in a folder, to its MD5. Empty if there is nothing."""
    found = attempt("storage", "list", path, "--md5") or {"entries": []}
    if "entries" not in found:
        return {path: found.get("md5")}
    return {f"{path}/{entry['name']}": entry.get("md5") for entry in found["entries"]}


def copy_to_card(folder, target):
    """Copy the package over. update.fuf goes last, so a half copy can't be installed."""
    present = card_md5s(target)
    files = sorted(
        folder.iterdir(), key=lambda file: (file.name == "update.fuf", file.name)
    )
    for file in files:
        path = f"{target}/{file.name}"
        if path in present:
            if present[path] == hashlib.md5(file.read_bytes()).hexdigest():
                continue
            flipctl("storage", "delete", path)
        flipctl("storage", "write", path, "--from-file", str(file))


def tidy_card(state):
    """Delete this fork's older packages and all quick ones, which can't restore any files.
    Other firmware packages are left alone."""
    names = [
        entry["name"] for entry in flipctl("storage", "list", "/ext/update")["entries"]
    ]
    ours = [name for name in names if VERSION.fullmatch(name[len("f7-update-") :])]
    ours.sort(key=lambda name: int(name.rsplit("f", 1)[1]))
    old = [
        name
        for name in ours[:-KEEP_ON_CARD]
        if name != f"f7-update-{state.get('installed')}"
    ]
    old += [
        name
        for name in names
        if name.endswith(QUICK)
        and VERSION.fullmatch(name[len("f7-update-") : -len(QUICK)])
    ]
    for name in old:
        flipctl("storage", "delete", f"/ext/update/{name}", "--recursive")


# Files on the card


def read_resources(folder):
    """Map each file the release puts on the card to its MD5 and size."""
    files = {}
    with tarfile.open(folder / "resources.tar.gz") as archive:
        for member in archive:
            if member.isfile():
                digest = hashlib.md5(archive.extractfile(member).read()).hexdigest()
                files[f"/ext/{member.name}"] = (digest, member.size)
    return files


def parents(paths):
    return {
        str(folder) for path in paths for folder in pathlib.PurePosixPath(path).parents
    }


def check_resources(files, only=None):
    """Return the paths that are wrong or missing on the card, out of all files or `only` some."""
    folders, wrong = {}, []
    for path in files:
        folders.setdefault(path.rpartition("/")[0], []).append(path)
    for folder, inside in sorted(folders.items()):
        wanted = [path for path in inside if only is None or path in only]
        together = CALL_SIZE + sum(files[path][1] for path in inside)
        one_by_one = sum(CALL_SIZE + files[path][1] for path in wanted)
        found = {}
        # /ext itself also has files of the user, so never hash all of it.
        if folder != "/ext" and together <= one_by_one:
            found = card_md5s(folder)
        else:
            for path in wanted:
                found.update(card_md5s(path))
        wrong += [path for path in wanted if found.get(path) != files[path][0]]
    return wrong


def pack(folder, paths, target):
    """Put some of the release's files in an archive that the Flipper can unpack."""
    wanted = parents(paths) | set(paths)
    # No date or name in the header, so that packing the same files gives the same archive.
    with tarfile.open(folder / "resources.tar.gz") as source, open(
        target, "wb"
    ) as raw, gzip.GzipFile("", "wb", fileobj=raw, mtime=0) as packed, tarfile.open(
        fileobj=packed, mode="w", format=tarfile.USTAR_FORMAT
    ) as archive:
        members = [m for m in source if m.name and f"/ext/{m.name}" in wanted]
        # The Manifest says which release the files belong to, so it goes last.
        for member in sorted(members, key=lambda m: f"/ext/{m.name}" == MANIFEST):
            data = source.extractfile(member) if member.isfile() else None
            archive.addfile(member, data)


def unpack_size(files, paths):
    return sum(files[path][1] + FILE_SIZE for path in paths)


def unpack_on_card(archive):
    """Overwrite files on the card. Only an MD5 check afterwards tells if it worked."""
    try:
        flipctl("raw", f"storage extract {archive} /ext", "--seconds", "50")
    except Wait as reason:
        log(f"unpacking on the Flipper: {reason}")


def send_files(folder, files, paths):
    """Send some of the release's files again."""
    parts, size = [], MAX_UNPACK
    for path in sorted(paths, key=lambda path: path == MANIFEST):
        size += unpack_size(files, [path])
        if size > MAX_UNPACK:
            parts.append([])
            size = unpack_size(files, [path])
        parts[-1].append(path)
    local, card = DATA / "repair.tar.gz", "/ext/update/repair.tar.gz"
    for part in parts:
        pack(folder, part, local)
        attempt("storage", "delete", card)
        flipctl("storage", "write", card, "--from-file", str(local))
        unpack_on_card(card)
        flipctl("storage", "delete", card)
        local.unlink()


# Quick update


def fingerprint(folder):
    return hashlib.sha256((folder / "resources.tar.gz").read_bytes()).hexdigest()


def plan_quick(state, folder, status):
    """Compare the release with the one on the card. Raise SendAll unless that is reliable."""
    basis = state.get("checked")
    if not basis:
        raise SendAll("the files on the card have not been checked")
    if not runs(status, basis):
        raise SendAll(f"the Flipper isn't running {basis['version']}")
    old = folder.with_name(package_folder(basis))
    try:
        if fingerprint(old) != basis["resources"]:
            raise SendAll(f"{basis['version']} has changed on this Mac")
        before, after = read_resources(old), read_resources(folder)
    except (OSError, tarfile.TarError) as error:
        raise SendAll(f"{basis['version']} can't be read on this Mac: {error}")
    changed = [path for path in after if before.get(path) != after[path]]
    removed = [path for path in before if path not in after]
    # An app is built for one API version, so a new one changes every app and ends up here too.
    if unpack_size(after, changed) > MAX_UNPACK:
        raise SendAll("too much has changed")
    # The card ignores case, so removing "A" would also remove a new "a".
    names = {name.lower() for name in parents(after) | set(after)}
    if parents(before) - parents(after) or names & {path.lower() for path in removed}:
        raise SendAll("folders were removed or files renamed")
    if card_md5s(MANIFEST).get(MANIFEST) != before[MANIFEST][0]:
        raise SendAll(f"the files on the card aren't from {basis['version']}")
    return {"basis": before[MANIFEST][0], "changed": changed, "removed": removed}


def quick_package(folder, changed):
    """Make a package with the same firmware, and only the changed files next to it."""
    # The line must stay, empty and with its space, as in fbt's updater_minpackage. Without
    # it the Flipper finds none of the fields that follow, such as the option bytes.
    fields, count = re.subn(
        rb"(?m)^Resources: \S+$", b"Resources: ", (folder / "update.fuf").read_bytes()
    )
    if count != 1:
        raise SendAll("update.fuf looks different than expected")
    target = folder.with_name(folder.name + QUICK)
    shutil.rmtree(target, ignore_errors=True)
    target.mkdir()
    for file in folder.iterdir():
        if file.name not in ("resources.tar.gz", "update.fuf"):
            shutil.copyfile(file, target / file.name)
    pack(folder, changed, target / "changed.tar.gz")
    (target / "update.fuf").write_bytes(fields)
    return target


def place_changes(state, folder, files):
    """Bring the card to the release that a quick update installed. Can be run again at any
    point. Return how many files were checked, and the wrong ones."""
    basis, checked, removed = (
        state["quick"][k] for k in ("basis", "changed", "removed")
    )
    if card_md5s(MANIFEST).get(MANIFEST) not in (basis, files[MANIFEST][0]):
        log("the files on the card were replaced, so all of them are checked")
        checked = list(files)
    for path in removed:
        attempt("storage", "delete", path)
        if card_md5s(path):
            raise Wait(f"{path} can't be deleted")
    unpack_on_card(f"{card_folder(state)}/changed.tar.gz")
    wrong = check_resources(files, checked)
    if wrong:
        send_files(folder, files, wrong)
        wrong = check_resources(files, wrong)
    return len(checked), wrong


# State


def load_state():
    try:
        return json.loads((DATA / "state.json").read_text())
    except FileNotFoundError:
        return {}


def save_state(state):
    DATA.mkdir(parents=True, exist_ok=True)
    partial = DATA / "state.json.partial"
    partial.write_text(json.dumps(state, indent=2) + "\n")
    partial.replace(DATA / "state.json")


def log(message):
    print(f"{time.strftime('%Y-%m-%d %H:%M:%S')} {message}", flush=True)


def notify(message):
    log(message)
    script = 'on run argv\ndisplay notification (item 1 of argv) with title "Flipper"\nend run'
    subprocess.run(["/usr/bin/osascript", "-e", script, message], capture_output=True)


# Commands


def check(state):
    if not connected():
        return
    status = flipctl("status")
    if state.get("waiting") and runs(status, state["waiting"]):
        finish(state, status)
    release = parse_release(fetch("update.json", 64 * 1024))
    if runs(status, release):
        if state.get("installed") != release["version"]:
            state["installed"] = release["version"]
            save_state(state)
        return
    known = release["version"] in (state.get("offered"), state.get("installed"))
    if known and not (
        state.get("auto")
        and state.get("waiting") == release
        and state.get("tried") != release["version"]
    ):
        return
    ready(status)
    if not known:
        log(f"found {release['version']}")
    send(state, release, status)
    if state.get("auto"):
        auto_install(state)
    else:
        notify(
            f"{release['version']} is ready. Run flipper-update install to install it."
        )


def send(state, release, status):
    """Copy the release to the card, or only what changed if that is enough."""
    folder = download(release)
    try:
        quick = plan_quick(state, folder, status)
        folder = quick_package(folder, quick["changed"])
    except SendAll as reason:
        log(f"sending everything: {reason}")
        quick = None
    if "quick" in state and not (quick and state["waiting"] == release):
        # It no longer fits the card, so nobody should install it from the Flipper's menu.
        attempt("storage", "delete", card_folder(state), "--recursive")
        del state["quick"], state["waiting"]
    # Saved before the copy: once update.fuf is there, someone can install it by hand.
    state["waiting"] = release
    if quick:
        state["quick"] = quick
    save_state(state)
    copy_to_card(folder, card_folder(state))
    state["offered"] = release["version"]
    save_state(state)


def auto_install(state):
    """Install the waiting release without asking. Each release gets one try."""
    release = state["waiting"]
    if state.get("tried") == release["version"]:
        return
    # Someone may have started using the Flipper while the package was copied.
    ready(flipctl("status"))
    state["tried"] = release["version"]
    save_state(state)
    log(f"installing {release['version']} without asking")
    try:
        confirm_update(f"{card_folder(state)}/update.fuf")
        finish(state, wait_for(state))
    except Busy:
        del state["tried"]
        save_state(state)
        raise
    except Problem as problem:
        state["auto"] = False
        state.pop("checked", None)  # The next try sends everything.
        save_state(state)
        raise Problem(f"{problem} Installing without asking is now off.")


def confirm_update(path, timeout=300):
    """Answer the question flipctl asks a person. Only used after `auto-on`."""
    ours, theirs = pty.openpty()
    try:
        run = subprocess.Popen(
            [str(FLIPCTL), "danger", "update", path],
            stdin=theirs,
            stdout=theirs,
            stderr=theirs,
        )
        os.close(theirs)
        seen, answered, deadline = b"", False, time.time() + timeout
        while time.time() < deadline:
            if select.select([ours], [], [], 1)[0]:
                try:
                    data = os.read(ours, 4096)
                except OSError:  # Linux reports a closed terminal this way.
                    data = b""
                if not data:
                    break
                seen += data
            if not answered and seen.endswith(b'Type "update" to continue: '):
                os.write(ours, b"update\n")
                answered = True
            if run.poll() is not None and not select.select([ours], [], [], 0)[0]:
                break
        try:
            code = run.wait(timeout=10)
        except subprocess.TimeoutExpired:
            run.kill()
            run.wait()
            raise Problem("flipctl did not finish starting the update.")
    finally:
        os.close(ours)
    if code or not answered:
        lines = seen.decode(errors="replace").split("\n")
        reason = next((line.strip() for line in reversed(lines) if line.strip()), "")
        if "Another flipctl process" in reason:
            raise Busy(reason)
        raise Problem(f"the update did not start. {reason}")


def install(state):
    release = state.get("waiting")
    if not release:
        raise Problem("no release is waiting. Run `check` first.")
    if not connected():
        raise Problem("connect the Flipper over USB first.")
    status = flipctl("status")
    if not runs(status, release):
        ready(status)
        send(state, release, status)
        # flipctl asks for a typed confirmation in this terminal.
        manifest = f"{card_folder(state)}/update.fuf"
        if subprocess.run([str(FLIPCTL), "danger", "update", manifest]).returncode:
            raise Problem("the update did not start.")
        status = wait_for(state)
    finish(state, status)


def wait_for(state, minutes=15):
    """Return the Flipper's status once it runs the waiting release."""
    log("Installing. Keep the cable connected.")
    release = state["waiting"]
    deadline = time.time() + minutes * 60
    while time.time() < deadline:
        # Looking for the port costs the Flipper nothing. It appears when the update is done.
        time.sleep(2)
        try:
            if connected():
                status = flipctl("status", timeout=30)
                if runs(status, release):
                    return status
        except Wait:
            pass
    state.pop("checked", None)  # The next try sends everything.
    save_state(state)
    raise Problem(
        f"the Flipper isn't running {release['version']} after {minutes} minutes."
    )


def finish(state, status):
    """Bring the files on the card to the installed release if needed, and check them."""
    release = state["waiting"]
    folder = download(release)
    files = read_resources(folder)
    if "quick" in state:
        no_app(status)
        # From here on the card is between two releases, until all changed files are right.
        state.pop("checked", None)
        save_state(state)
        count, wrong = place_changes(state, folder, files)
        if wrong:
            no_app(flipctl("status"))  # An app may have kept its files open.
        done = f"The {count} files that changed are right."
    else:
        count, wrong = len(files), check_resources(files)
        done = f"All {count} files on the card are right."
    for key in ("waiting", "quick", "checked", "problem"):
        state.pop(key, None)
    state["installed"] = release["version"]
    if not wrong:
        mark_checked(state, release, folder)
    save_state(state)
    if wrong:
        shown = ", ".join(wrong[:5])
        raise Problem(
            f"{release['version']} is installed, but {len(wrong)} of {count} files"
            f" on the card are wrong or missing: {shown}"
        )
    tidy_card(state)
    for other in folder.parent.iterdir():
        if other != folder:
            shutil.rmtree(other)
    notify(f"{release['version']} is installed. {done}")


def mark_checked(state, release, folder):
    """Remember that every file on the card is right, so the next update can be quick."""
    state["checked"] = {**release, "resources": fingerprint(folder)}


def verify(state, fix=False):
    release = state.get("waiting") or parse_release(fetch("update.json", 64 * 1024))
    status = flipctl("status")
    if not runs(status, release):
        raise Problem(f"the Flipper isn't running {release['version']}.")
    folder = download(release)
    files = read_resources(folder)
    wrong = check_resources(files)
    for path in wrong:
        print(path)
    if wrong:
        state.pop("checked", None)  # Also if sending them is cut off.
        save_state(state)
    if wrong and fix:
        no_app(status)
        print(f"Sending {len(wrong)} files again.")
        send_files(folder, files, wrong)
        wrong = check_resources(files, wrong)
    print(
        f"{release['version']}: {len(files) - len(wrong)} of {len(files)} files are right."
    )
    if not wrong:
        mark_checked(state, release, folder)
        save_state(state)
    return 1 if wrong else 0


def repair(state):
    return verify(state, fix=True)


def show(state):
    print(json.dumps(state, indent=2))


def auto_on(state):
    state["auto"] = True
    save_state(state)
    print("New releases are now installed without asking.")


def auto_off(state):
    state["auto"] = False
    save_state(state)
    print("You are asked before every install.")


def setup(_state):
    DATA.mkdir(parents=True, exist_ok=True)
    script = DATA / "flipper_update.py"
    if pathlib.Path(__file__).resolve() != script.resolve():
        shutil.copyfile(__file__, script)
    job = {
        "Label": LABEL,
        "ProgramArguments": ["/usr/bin/python3", str(script), "check"],
        "RunAtLoad": True,
        "StartInterval": 300,
        "ProcessType": "Background",
        "StandardOutPath": str(DATA / "log.txt"),
        "StandardErrorPath": str(DATA / "log.txt"),
    }
    remove(_state)
    PLIST.write_bytes(plistlib.dumps(job))
    subprocess.run(["launchctl", "bootstrap", domain(), str(PLIST)], check=True)
    print(f"Checking every five minutes. Log: {DATA / 'log.txt'}")


def remove(_state):
    subprocess.run(["launchctl", "bootout", f"{domain()}/{LABEL}"], capture_output=True)
    PLIST.unlink(missing_ok=True)


def domain():
    uid = subprocess.run(
        ["id", "-u"], capture_output=True, text=True, check=True
    ).stdout.strip()
    return f"gui/{uid}"


COMMANDS = {
    "check": check,
    "install": install,
    "verify": verify,
    "repair": repair,
    "status": show,
    "auto-on": auto_on,
    "auto-off": auto_off,
    "setup": setup,
    "remove": remove,
}


def main():
    parser = argparse.ArgumentParser(
        description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter
    )
    parser.add_argument("command", choices=COMMANDS)
    command = parser.parse_args().command
    DATA.mkdir(parents=True, exist_ok=True)
    with open(DATA / "lock", "w") as lock:
        try:
            fcntl.flock(lock, fcntl.LOCK_EX | fcntl.LOCK_NB)
        except BlockingIOError:
            print("Another update command is running.")
            return 0 if command == "check" else 1
        state = load_state()
        try:
            return COMMANDS[command](state) or 0
        except Wait as reason:
            log(f"waiting: {reason}")
            return 0 if command == "check" else 1
        except Problem as problem:
            if command != "check":
                log(f"Problem: {problem}")
            elif state.get("problem") != str(problem):
                state["problem"] = str(problem)
                save_state(state)
                notify(f"Problem: {problem}")
            return 1


if __name__ == "__main__":
    sys.exit(main())
