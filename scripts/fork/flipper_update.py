#!/usr/bin/env python3
"""Keep a USB-connected Flipper on the latest release of this fork.

    flipper_update.py check      find, download and copy over a new release
    flipper_update.py install    install the release that is waiting on the Flipper
    flipper_update.py verify     compare the Flipper with the release it runs
    flipper_update.py status     show what is installed, waiting and skipped
    flipper_update.py auto-on    let `check` install releases without asking
    flipper_update.py auto-off   ask before every install again
    flipper_update.py setup      run `check` every five minutes on this Mac
    flipper_update.py remove     stop doing that

It only talks to the Flipper through flipctl. A release is offered once: if you go back to
an older firmware afterwards, you stay there until a newer release comes out.

Installing without asking is off until you turn it on. It tries each release once, and turns
itself off if an install fails or leaves wrong files on the card.
"""

import argparse
import fcntl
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


class Wait(Exception):
    """Not now. Try again on the next check."""


class Busy(Wait):
    """Another program is using the Flipper."""


class Problem(Exception):
    """Something is wrong and a person should know."""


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
        raise Wait(f"flipctl {args[0]} took too long")
    if run.returncode:
        raise Wait((run.stderr or run.stdout).strip() or f"flipctl {args[0]} failed")
    return json.loads(run.stdout) if run.stdout.strip() else None


def connected():
    return len(flipctl("ports", timeout=20)) == 1


def ready(status):
    """Raise Wait unless the Flipper can take an update right now."""
    if status["firmware"]["fork"] != "Momentum":
        raise Wait("the Flipper isn't running Momentum")
    if status["app"]:
        raise Wait("an app is open on the Flipper")
    if int(status["battery"]["percent"]) < MIN_BATTERY:
        raise Wait(f"the battery is below {MIN_BATTERY}%")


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


def card_folder(release):
    return f"/ext/update/{package_folder(release)}"


def listing(path, *flags):
    return {
        entry["name"]: entry
        for entry in flipctl("storage", "list", path, *flags)["entries"]
    }


def manifest(release):
    return f"{card_folder(release)}/update.fuf"


def copy_to_card(release, folder):
    """Copy the package over. update.fuf goes last, so a half copy can't be installed."""
    target = card_folder(release)
    updates = listing("/ext/update") if "update" in listing("/ext") else {}
    present = listing(target, "--md5") if package_folder(release) in updates else {}
    files = sorted(
        folder.iterdir(), key=lambda file: (file.name == "update.fuf", file.name)
    )
    for file in files:
        entry = present.get(file.name)
        if entry and entry.get("md5") == hashlib.md5(file.read_bytes()).hexdigest():
            continue
        if entry:
            flipctl("storage", "delete", f"{target}/{file.name}")
        flipctl("storage", "write", f"{target}/{file.name}", "--from-file", str(file))


def tidy_card(state):
    """Delete this fork's older packages. Other firmware packages are left alone."""
    ours = [
        name
        for name in listing("/ext/update")
        if VERSION.fullmatch(name[len("f7-update-") :])
    ]
    ours.sort(key=lambda name: int(name.rsplit("f", 1)[1]))
    for name in ours[:-KEEP_ON_CARD]:
        if name != f"f7-update-{state.get('installed')}":
            flipctl("storage", "delete", f"/ext/update/{name}", "--recursive")


def expected_resources(folder):
    """Map each folder on the card to the files and MD5s the release puts there."""
    expected = {}
    with tarfile.open(folder / "resources.tar.gz") as archive:
        for member in archive:
            if member.isfile():
                path = pathlib.PurePosixPath("/ext") / member.name.lstrip("./")
                digest = hashlib.md5(archive.extractfile(member).read()).hexdigest()
                expected.setdefault(str(path.parent), {})[path.name] = digest
    return expected


def check_resources(folder):
    wrong, count = [], 0
    for path, files in sorted(expected_resources(folder).items()):
        try:
            found = listing(path, "--md5")
        except Wait:
            found = {}
        for name, digest in files.items():
            count += 1
            if found.get(name, {}).get("md5") != digest:
                wrong.append(f"{path}/{name}")
    return count, wrong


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
    waiting = state.get("waiting")
    if waiting and runs(status, waiting):
        finish(state)
    release = parse_release(fetch("update.json", 64 * 1024))
    if runs(status, release):
        if state.get("installed") != release["version"]:
            state["installed"] = release["version"]
            save_state(state)
        return
    if release["version"] in (state.get("offered"), state.get("installed")):
        if state.get("auto") and state.get("waiting") == release:
            auto_install(state)
        return
    ready(status)
    log(f"found {release['version']}")
    copy_to_card(release, download(release))
    state.update(waiting=release, offered=release["version"])
    save_state(state)
    if state.get("auto"):
        auto_install(state)
    else:
        notify(
            f"{release['version']} is ready. Run flipper-update install to install it."
        )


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
        confirm_update(manifest(release))
        wait_for(release)
        finish(state)
    except Busy:
        del state["tried"]
        save_state(state)
        raise
    except Problem as problem:
        state["auto"] = False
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
        copy_to_card(release, download(release))
        # flipctl asks for a typed confirmation in this terminal.
        command = [str(FLIPCTL), "danger", "update", manifest(release)]
        if subprocess.run(command).returncode:
            raise Problem("the update did not start.")
        wait_for(release)
    finish(state)


def wait_for(release, minutes=15):
    log("Installing. Keep the cable connected.")
    deadline = time.time() + minutes * 60
    while time.time() < deadline:
        time.sleep(10)
        try:
            if connected() and runs(flipctl("status", timeout=30), release):
                return
        except Wait:
            pass
    raise Problem(
        f"the Flipper isn't running {release['version']} after {minutes} minutes."
    )


def finish(state):
    """Record the installed release, then check its files on the card."""
    release = state.pop("waiting")
    state["installed"] = release["version"]
    state.pop("problem", None)
    save_state(state)
    folder = download(release)
    count, wrong = check_resources(folder)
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
    notify(
        f"{release['version']} is installed. All {count} files on the card are right."
    )


def verify(state):
    release = state.get("waiting") or parse_release(fetch("update.json", 64 * 1024))
    if not runs(flipctl("status"), release):
        raise Problem(f"the Flipper isn't running {release['version']}.")
    count, wrong = check_resources(download(release))
    for path in wrong:
        print(path)
    print(f"{release['version']}: {count - len(wrong)} of {count} files are right.")
    return 1 if wrong else 0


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
