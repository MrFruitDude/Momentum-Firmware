"""Stop the updater at every step, let it go on, and compare the card with the full release.

The stand-in Flipper keeps its card in a real folder. The tests use small made-up releases.
To use real ones, put each package and its update.json in a folder and name the folders:

    FLIPPER_RELEASES=/path/f020:/path/f021 python3 -m unittest test_quick_update -v

FLIPPER_PART=1/4 to 4/4 split the interruptions, to run them side by side.
"""

import collections
import hashlib
import json
import os
import pathlib
import re
import shutil
import tarfile
import tempfile
import types
import unittest
from unittest import mock

import flipper_update as fu
from test_flipper_update import tar

SOURCE = pathlib.Path(fu.__file__).read_text()
FIELDS = (
    "Info Loader Firmware Radio Resources OB_reference OB_mask Splashscreen".split()
)
MINE = {
    "nfc/my card.nfc": b"mine",
    "apps_data/totp/totp.conf": b"mine too",
    "notes.txt": b"x",
}


class Killed(BaseException):
    """The Mac's side is gone: killed, asleep or switched off."""


# The updater's own functions, for the stand-ins that call them.
REAL = {fu: dict(vars(fu))}


def load(*changes):
    """The updater as a fresh module, with lines replaced to break it on purpose."""
    source = SOURCE
    for old, new in changes:
        assert source.count(old) == 1, old
        source = source.replace(old, new)
    module = types.ModuleType("updater")
    module.__file__ = fu.__file__
    exec(compile(source, "updater", "exec"), module.__dict__)
    REAL[module] = dict(vars(module))
    return module


# MD5s of the files in the base cards. The card links to them, and most never change.
BASE = {}


def md5(path):
    known = BASE.get(path.stat().st_ino)
    return known or hashlib.md5(path.read_bytes()).hexdigest()


def files_in(folder):
    return {str(p.relative_to(folder)): p for p in folder.rglob("*") if p.is_file()}


def reset(card, base):
    """Make the card a copy of the base again. Much faster than linking all files each time."""
    card.mkdir(parents=True, exist_ok=True)
    wanted = files_in(base)
    for name, path in files_in(card).items():
        if name in wanted and path.samefile(wanted[name]):
            del wanted[name]
        else:
            path.unlink()
    for folder in sorted(card.rglob("*"), reverse=True):
        if folder.is_dir() and not (base / folder.relative_to(card)).is_dir():
            folder.rmdir()
    for name, path in wanted.items():
        (card / name).parent.mkdir(parents=True, exist_ok=True)
        os.link(path, card / name)


def tree(folder):
    """MD5 of every file on the card except packages and what flipctl leaves behind."""
    return {
        name: md5(path)
        for name, path in files_in(folder).items()
        if not name.startswith("update/")
    }


class Flipper:
    """Answers flipctl from a folder. Never writes into a file, so cards can share files."""

    def __init__(self, module, card, commit):
        self.module, self.card, self.commit = module, card, commit
        self.app, self.battery = None, 100
        self.step, self.stop_at, self.how, self.cut = 0, None, None, 0
        self.log, self.sent, self.flashed = [], 0, []
        self.unplugged, self.unpack_works = False, True

    def path(self, name):
        assert name.startswith("/ext/") or name == "/ext", name
        return self.card / name[len("/ext/") :]

    def stopping(self, *what):
        """Count a step. Return how it should go wrong, if it is this one's turn."""
        if self.unplugged and what[0] != "save":
            raise self.module.Unreachable("no Flipper")
        self.step += 1
        self.log.append(what)
        return self.how if self.step == self.stop_at else None

    def run(self, what, work, half=lambda: None):
        how = self.stopping(*what)
        if how == "killed before":
            raise Killed
        if how == "refused":
            raise self.module.Wait("the Flipper said no")
        if how in ("killed during", "cable during"):
            half()
        if how == "cable during":
            self.unplugged = True
            raise self.module.Unreachable("the cable was pulled")
        if how == "too slow":
            work()
            raise self.module.Unreachable("no answer")
        if how == "killed during":
            raise Killed
        answer = work()
        if how == "killed after":
            raise Killed
        return answer

    def flipctl(self, *args, timeout=None):
        if args[0] == "ports":
            return ["/dev/cu.usbmodemflip_Test1"]
        if args[0] == "status":
            return self.run(args, self.status)
        if args[0] == "raw":
            self.app_check()
            words = args[1].split()
            assert words[:2] == ["storage", "extract"] and words[3] == "/ext", args
            assert args[2:] == ("--seconds", "50")
            if not self.unpack_works:
                raise self.module.Unreachable("no answer")
            half = lambda: self.unpack(words[2], self.cut)
            return self.run(args, lambda: self.unpack(words[2]), half)
        assert args[0] == "storage"
        path = self.path(args[2])
        if args[1] == "list":
            return self.run(args, lambda: self.list(path, "--md5" in args))
        if args[1] == "write":
            assert args[3] == "--from-file"
            return self.run(
                args,
                lambda: self.write(path, args[4]),
                lambda: self.write(
                    path.with_name(".flipctl-upload"), args[4], half=True
                ),
            )
        assert args[1] == "delete" and len(args) == 3 + ("--recursive" in args), args
        return self.run(
            args, lambda: self.delete(path), lambda: self.delete(path, True)
        )

    def app_check(self):
        assert not self.app, "files must not change while an app is open"

    def status(self):
        return {
            "app": self.app,
            "battery": {"percent": str(self.battery)},
            "firmware": {"commit": self.commit[:8], "fork": "Momentum"},
        }

    def list(self, path, hashes):
        if path.is_file():
            return {"path": "x", "type": "file", "md5": md5(path)}
        if not path.is_dir():
            raise self.module.Wait("There is no such file or folder.")
        entries = []
        for item in path.iterdir():
            entries.append({"name": item.name, "type": "folder"})
            if item.is_file():
                entries[-1]["type"] = "file"
                if hashes:
                    entries[-1]["md5"] = md5(item)
        return {"entries": entries}

    def write(self, path, source, half=False):
        data = pathlib.Path(source).read_bytes()
        if path.name != ".flipctl-upload" and path.exists():
            raise self.module.Wait(f"{path} already exists.")
        path.parent.mkdir(parents=True, exist_ok=True)
        path.unlink(missing_ok=True)
        path.write_bytes(data[: len(data) // 2] if half else data)
        self.sent += len(data)
        if path.name == "update.fuf" and not half:
            self.package_is_complete(path.parent)

    def delete(self, path, half=False):
        if not path.exists():
            raise self.module.Wait("There is no such file or folder.")
        if path.is_dir():
            files = sorted(path.iterdir())
            for file in files[: len(files) // 2] if half else files:
                file.unlink()
            if not half:
                path.rmdir()
        elif not half:
            path.unlink()

    def unpack(self, archive, cut=None):
        """Like the firmware: stops at the first thing that fails, and says so only in text."""
        source = self.path(archive)
        if not source.is_file():
            return {"output": "Failed to open archive"}
        self.extract(source, cut)
        return {"output": "Decompression success"}

    def extract(self, source, cut=None):
        with tarfile.open(source) as archive:
            files = 0
            for member in archive:
                target = self.card / member.name
                if member.isdir():
                    target.mkdir(exist_ok=True)
                    continue
                data = archive.extractfile(member).read()
                target.unlink(missing_ok=True)  # The firmware writes into the file.
                if files == cut:
                    target.write_bytes(data[: len(data) // 2])
                    return
                target.write_bytes(data)
                files += 1

    def fields(self, package):
        """Read update.fuf like update_manifest.c: only forwards, and to the end if need be."""
        text, at, found = (package / "update.fuf").read_text(), 0, {}
        for key in FIELDS:
            match = re.compile(rf"(?m)^{key.replace('_', ' ')}: ?").search(text, at)
            at = match.end() if match else len(text)
            found[key] = text[at:].partition("\n")[0] if match else None
            if found[key] == "" and text[at - 1 : at] == ":":
                found[key] = "the next line"
        return found

    def package_is_complete(self, package):
        fields = self.fields(package)
        for key in ("Loader", "Firmware", "Radio", "Splashscreen"):
            assert fields[key] and (package / fields[key]).is_file(), f"no {key}"

    def flash(self, manifest):
        """What the Flipper does with a package. It goes on without the Mac."""
        self.app_check()
        package = self.path(manifest).parent
        fields = self.fields(package)
        self.package_is_complete(package)
        same = {**self.expected_fields[package.name.replace(fu.QUICK, "")]}
        same["Resources"] = fields["Resources"]
        assert fields == same, f"other fields changed: {fields}"
        assert fields["Resources"] in ("", "resources.tar.gz"), fields["Resources"]
        if fields["Resources"]:
            # update_task_cleanup_resources, then the whole archive.
            for line in (self.card / "Manifest").read_text().splitlines():
                if line.startswith("F:") and line.count(":") >= 3:
                    path = self.card / line.split(":", 3)[3]
                    path.unlink(missing_ok=True)
            self.extract(package / "resources.tar.gz")
        self.commit = self.commits[fields["Info"]]
        self.flashed.append(package.name)

    def install(self, manifest):
        how = self.stopping("danger", "update", manifest)
        if how == "killed before":
            raise Killed
        if how in ("refused", "cable during"):
            self.unplugged = how != "refused"
            raise self.module.Problem("the update did not start.")
        self.flash(manifest)
        if how:
            raise Killed


class Release:
    def __init__(self, info, package):
        self.info, self.package = info, package
        self.version, self.commit = info["version"], info["commit"]
        self.folder = None

    def unpack(self, where):
        """The unpacked package, as `download` leaves it."""
        self.folder = where / f"f7-update-{self.version}"
        self.folder.mkdir()
        archive = where / "package.tgz"
        archive.write_bytes(self.package)
        fu.unpack(archive, self.folder.name, self.folder)
        archive.unlink()
        self.files = {
            path[len("/ext/") :]: digest
            for path, (digest, _) in fu.read_resources(self.folder).items()
        }


def made_up(number, files):
    version = f"mntm-f{number:03}"
    lines = ["V:0", f"T:{number}"]
    folders = {str(p) for f in files for p in pathlib.PurePosixPath(f).parents} - {"."}
    lines += [f"D:{folder}" for folder in sorted(folders)]
    for name, data in files.items():
        lines.append(f"F:{hashlib.md5(data).hexdigest()}:{len(data)}:{name}")
    manifest = "\n".join(lines).encode() + b"\n"
    inside = {"Manifest": manifest, **{folder: None for folder in sorted(folders)}}
    top = f"f7-update-{version}"
    fuf = (
        f"Version: 2\nInfo: {version}\nLoader: updater.bin\nFirmware: firmware.dfu\n"
        "Radio: radio.bin\nResources: resources.tar.gz\n# never change these\n"
        "OB reference: AA 79\nOB mask: FF 7F\nSplashscreen: splash.bin\n"
    )
    package = tar(
        {
            top: None,
            f"{top}/update.fuf": fuf.encode(),
            f"{top}/firmware.dfu": version.encode() * 9,
            f"{top}/updater.bin": version.encode(),
            f"{top}/radio.bin": b"radio",
            f"{top}/firstboot.bin": b"first",
            f"{top}/splash.bin": b"splash",
            f"{top}/resources.tar.gz": tar({**inside, **files}),
        }
    )
    info = {
        "version": version,
        "commit": f"{number:02x}" * 20,
        "package": f"flipper-z-f7-update-{version}.tgz",
        "size": len(package),
        "sha256": hashlib.sha256(package).hexdigest(),
    }
    return Release(info, package)


SAME = {f"apps/Games/game{n}.fap": b"%d" % n * 900 for n in range(6)}
FIRST = {
    **SAME,
    "apps/NFC/nfc.fap": b"old nfc",
    "apps/NFC/old.fap": b"goes away",
    "apps_data/cli/plugins/cli_nfc.fal": b"old plugin",
}
SECOND = {
    **SAME,
    "apps/NFC/nfc.fap": b"new nfc!",
    "apps/New/folder/new.fap": b"comes in",
    "apps_data/cli/plugins/cli_nfc.fal": b"new plugin",
}
# Real builds often switch back to an earlier version of a file, like the plugin here.
THIRD = {
    **SECOND,
    "apps/NFC/nfc.fap": b"third",
    "apps/Games/game1.fap": b"third",
    "apps_data/cli/plugins/cli_nfc.fal": b"old plugin",
}


class QuickUpdate(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        folder = tempfile.TemporaryDirectory()
        cls.addClassCleanup(folder.cleanup)
        cls.home = pathlib.Path(folder.name)
        real = os.environ.get("FLIPPER_RELEASES")
        if real:
            cls.releases = []
            for place in map(pathlib.Path, real.split(":")):
                info = json.loads((place / "update.json").read_text())
                package = (place / info["package"]).read_bytes()
                cls.releases.append(Release(info, package))
        else:
            cls.releases = [made_up(20, FIRST), made_up(21, SECOND), made_up(22, THIRD)]
        cls.real = bool(real)
        unpacked = cls.home / "unpacked"
        unpacked.mkdir()
        for release in cls.releases:
            release.unpack(unpacked)
        # Reading and packing real releases hundreds of times would take most of the time.
        cls.known = {}
        cls.runs = collections.Counter()
        cls.by_hand = 0

    def start(self, old, module=fu, checked=True):
        """A Flipper and a Mac on which `old` was installed in full."""
        self.doCleanups()  # Undo the last start.
        shutil.rmtree(self.home / "data", ignore_errors=True)
        base = self.home / f"base-{old.version}"
        if not base.exists():
            flipper = Flipper(module, base, old.commit)
            base.mkdir()
            flipper.extract(old.folder / "resources.tar.gz")
            for name, data in MINE.items():
                (base / name).parent.mkdir(parents=True, exist_ok=True)
                (base / name).write_bytes(data)
            shutil.copytree(old.folder, base / "update" / old.folder.name)
            BASE.update({p.stat().st_ino: md5(p) for p in files_in(base).values()})
        card, data = self.home / "card", self.home / "data"
        reset(card, base)
        (data / "packages").mkdir(parents=True)
        for release in self.releases:
            if release in (old, self.latest):
                shutil.copytree(
                    release.folder,
                    data / "packages" / release.folder.name,
                    copy_function=os.link,
                )
        flipper = Flipper(module, card, old.commit)
        flipper.expected_fields = {
            r.folder.name: flipper.fields(r.folder) for r in self.releases
        }
        flipper.commits = {r.version: r.commit for r in self.releases}
        self.flipper, self.module = flipper, module
        self.notes, self.logs = [], []
        clock = [0]

        def sleep(seconds):
            clock[0] += seconds

        def save_state(state, really=REAL[module]["save_state"]):
            flipper.run(("save",), lambda: really(state))

        def read_resources(folder, really=REAL[module]["read_resources"]):
            key = (folder.name, (folder / "resources.tar.gz").stat().st_mtime_ns)
            if key not in self.known:
                self.known[key] = really(folder)
            return self.known[key]

        def pack(folder, paths, target, really=REAL[module]["pack"]):
            key = (module, folder.name, tuple(paths))
            if key not in self.known:
                really(folder, paths, target)
                self.known[key] = target.read_bytes()
            target.write_bytes(self.known[key])

        def subprocess_run(command, **_):
            assert command[1:3] == ["danger", "update"], command
            try:
                flipper.install(command[3])
            except module.Problem:
                return types.SimpleNamespace(returncode=1)
            return types.SimpleNamespace(returncode=0)

        for name, value in {
            "DATA": data,
            "flipctl": flipper.flipctl,
            "fetch": lambda name, limit: self.web(name),
            "confirm_update": lambda path: flipper.install(path),
            "notify": self.notes.append,
            "log": self.logs.append,
            "save_state": save_state,
            "read_resources": read_resources,
            "pack": pack,
            "time": types.SimpleNamespace(time=lambda: clock[0], sleep=sleep),
            "subprocess": types.SimpleNamespace(run=subprocess_run),
        }.items():
            patch = mock.patch.object(module, name, value)
            patch.start()
            self.addCleanup(patch.stop)
        state = {"installed": old.version, "offered": old.version, "auto": True}
        if checked:
            module.mark_checked(state, old.info, old.folder)
        module.save_state(state)
        flipper.step, flipper.log = 0, []
        return flipper

    def web(self, name):
        return (
            json.dumps(self.latest.info)
            if name == "update.json"
            else self.latest.package
        )

    def check(self, command="check"):
        """One run of the script, as launchd or a person starts it."""
        try:
            self.module.COMMANDS[command](self.module.load_state())
        except (self.module.Wait, self.module.Problem) as reason:
            return reason
        except Killed as reason:
            return reason
        return None

    def go_on(self):
        """Later runs, until nothing is left to do.

        Each release gets one try without asking. If that failed, or was cut off just before it
        began, the Flipper stays as it was until a person runs `install`. After a failure that
        is also so for later releases, until the person turns it on again."""
        self.flipper.stop_at, self.flipper.unplugged = None, False
        for _ in range(4):
            state = self.module.load_state()
            if state.get("installed") == self.latest.version:
                return
            asks = not state["auto"] and state.get("offered") == self.latest.version
            tried = state.get("tried") == self.latest.version
            by_hand = (asks or tried) and self.flipper.commit != self.latest.commit
            type(self).by_hand += by_hand
            self.check("install" if by_hand else "check")

    def assert_right(self, release=None):
        release = release or self.latest
        mine = {name: hashlib.md5(data).hexdigest() for name, data in MINE.items()}
        self.assertEqual(self.flipper.commit, release.commit)
        found, wanted = tree(self.flipper.card), {**release.files, **mine}
        if found != wanted:
            names = {n for n in {*found, *wanted} if found.get(n) != wanted.get(n)}
            self.fail(f"{len(names)} files are wrong: {sorted(names)[:5]}")

    def assert_manifest_is_true(self, new):
        """At any moment, the new Manifest on the card means that all its files are there."""
        found = tree(self.flipper.card)
        if found.get("Manifest") == new.files["Manifest"]:
            for name, digest in new.files.items():
                self.assertEqual(
                    found.get(name), digest, f"{name}, but the Manifest is new"
                )

    def every_stop(self, old, new, module=fu, checked=True):
        """Interrupt the update from old to new in every way at every step."""
        self.latest = new
        flipper = self.start(old, module, checked)
        self.assertIsNone(self.check(), self.logs)
        self.assert_right()
        name = new.folder.name + (fu.QUICK if checked else "")
        self.assertEqual(flipper.flashed, [name], self.logs)
        steps = flipper.log
        self.assertEqual("raw" in [what[0] for what in steps], checked)
        changed = sum(1 for n, d in new.files.items() if old.files.get(n) != d)
        part, parts = map(int, os.environ.get("FLIPPER_PART", "1/1").split("/"))
        count = 0
        for step, what in enumerate(steps, 1):
            ways = ["killed before", "killed after"]
            if what[0] != "save":
                ways += ["killed during", "cable during", "refused"]
            if what[0] == "raw":
                ways += ["too slow"]
            for how in ways:
                cuts = range(changed) if what[0] == "raw" and "during" in how else [0]
                for cut in cuts:
                    count += 1
                    if count % parts == part % parts:
                        yield step, what, how, cut

    def stop(self, old, new, step, how, cut, module=fu, checked=True):
        self.latest = new
        flipper = self.start(old, module, checked)
        flipper.stop_at, flipper.how, flipper.cut = step, how, cut
        self.told = self.check()
        self.runs[how] += 1
        self.assertGreaterEqual(flipper.step, step)
        return flipper

    def resume_everywhere(self, old, new, newer=None, checked=True):
        for step, what, how, cut in self.every_stop(old, new, checked=checked):
            with self.subTest(step=step, what=what[:3], how=how, cut=cut):
                self.stop(old, new, step, how, cut, checked=checked)
                if checked:  # A full update writes the Manifest first, as always.
                    self.assert_manifest_is_true(new)
                self.latest = newer or new
                self.go_on()
                self.assert_right()
                state = fu.load_state()
                self.assertNotIn("waiting", state)
                self.assertNotIn("quick", state)
                if state["auto"] or checked:
                    self.assertEqual(state["checked"]["version"], self.latest.version)
                else:  # A folder could not be read, and a full check says so.
                    self.assertIsInstance(self.told, fu.Problem)

    def test_every_interruption_ends_with_the_full_release(self):
        for old, new in zip(self.releases, self.releases[1:]):
            self.resume_everywhere(old, new)
        for base in self.home.glob("base-*"):
            for path in files_in(base).values():
                self.assertEqual(
                    BASE[path.stat().st_ino], hashlib.md5(path.read_bytes()).hexdigest()
                )
        print(
            f"\n{sum(self.runs.values())} interruptions: {dict(self.runs)},"
            f" {type(self).by_hand} needed `install`"
        )

    def test_every_interruption_of_a_full_update(self):
        if self.real:
            self.skipTest("the made-up releases are enough")
        self.resume_everywhere(*self.releases[:2], checked=False)

    def test_a_newer_release_comes_after_every_interruption(self):
        if self.real:
            self.skipTest("the made-up releases are enough")
        old, new, newer = self.releases
        self.resume_everywhere(old, new, newer)
        self.resume_everywhere(old, new, newer, checked=False)

    def test_stops_when_the_flipper_cannot_unpack(self):
        """The files are looked at even if the command never answers."""
        self.latest = self.releases[1]
        flipper = self.start(self.releases[0])
        flipper.unpack_works = False
        self.assertIsInstance(self.check(), fu.Problem)
        state = fu.load_state()
        self.assertFalse(state["auto"])
        self.assertNotIn("checked", state)
        flipper.unpack_works = True
        self.check("repair")
        self.assertIsNone(self.check())
        self.assertEqual(tree(flipper.card)["Manifest"], self.latest.files["Manifest"])

    def goes_back_everywhere(self, module=fu):
        """After an interruption someone installs only the old firmware. Then a release comes."""
        old, new = self.releases[:2]
        for step, what, how, cut in self.every_stop(old, new, module):
            if how != "killed during" or what[0] != "raw":
                continue
            flipper = self.stop(old, new, step, how, cut, module)
            flipper.commit = old.commit
            self.latest = self.releases[2]
            self.go_on()
            self.assert_right()

    def test_the_old_firmware_after_half_an_update_is_no_basis(self):
        if len(self.releases) > 2:
            self.goes_back_everywhere()
        else:
            self.skipTest("needs three releases")

    def test_the_tests_notice_a_broken_updater(self):
        if self.real:
            self.skipTest("the made-up releases are enough")
        old, new = self.releases[:2]
        for name, changes in {
            "Manifest first": [
                ('f"/ext/{m.name}" == MANIFEST)', "m.name != 'Manifest')")
            ],
            "plan not saved": [('        state["quick"] = quick\n', "        pass\n")],
            "Resources line dropped": [('b"Resources: ", (folder', 'b"", (folder')],
            "no space after Resources": [('b"Resources: ", (', 'b"Resources:", (')],
            "result not checked": [
                ("wrong = check_resources(files, checked)", "wrong = []")
            ],
        }.items():
            with self.subTest(name):
                broken = load(*changes)
                with self.assertRaises(AssertionError):
                    for step, _, how, cut in self.every_stop(old, new, broken):
                        self.stop(old, new, step, how, cut, broken)
                        self.assert_manifest_is_true(new)
                        self.go_on()
                        self.assert_right()
        with self.subTest("checked not cleared before the changes"):
            old_line = '        state.pop("checked", None)\n        save_state(state)\n        count'
            with self.assertRaises(AssertionError):
                self.goes_back_everywhere(load((old_line, "        count")))
        with self.subTest("waiting saved after the copy"):
            line = 'state["quick"] = quick\n    save_state(state)\n'
            with self.assertRaises(AssertionError):
                self.installed_by_hand_early(
                    load((line, line.replace("    save_state(state)\n", "")))
                )
        with self.subTest("wrong basis"):
            for line in ("if not runs(status, basis):", "if card_md5s(MANIFEST).get("):
                rest = (
                    "if False and card_md5s(MANIFEST).get("
                    if "card" in line
                    else "if False:"
                )
                with self.assertRaises(AssertionError):
                    self.other_firmware_between(load((line, rest)))

    def other_firmware_between(self, module=fu):
        first, second, third = self.releases
        self.latest = third
        flipper = self.start(second, module)
        # Only the firmware of another version, then only the files of another version.
        flipper.commit = first.commit
        self.check()
        self.assertEqual(flipper.flashed, [third.folder.name])
        self.assert_right()
        flipper = self.start(second, module)
        (flipper.card / "apps/New/folder/new.fap").unlink()
        flipper.extract(first.folder / "resources.tar.gz")
        self.check()
        self.assertEqual(flipper.flashed, [third.folder.name])

    @unittest.skipIf(os.environ.get("FLIPPER_RELEASES"), "uses the made-up releases")
    def test_other_firmware_in_between_means_a_full_update(self):
        self.other_firmware_between()

    def full(self, change):
        self.latest = self.releases[1]
        flipper = self.start(self.releases[0])
        change(flipper)
        self.check()
        self.assertEqual(flipper.flashed, [self.latest.folder.name], self.logs)
        self.assert_right()
        return self.logs

    def test_sends_everything_when_something_does_not_fit(self):
        packages = lambda: self.module.DATA / "packages"
        first = self.releases[0].folder.name

        def edit(name, data):
            (packages() / first / name).unlink()
            (packages() / first / name).write_bytes(data)

        def forget(_):
            state = fu.load_state()
            del state["checked"]
            fu.save_state(state)

        for name, change in {
            "never checked": forget,
            "old package gone": lambda _: shutil.rmtree(packages() / first),
            "old package changed": lambda _: edit("resources.tar.gz", b"x"),
            "card Manifest gone": lambda f: (f.card / "Manifest").unlink()
            or (f.card / "Manifest").write_text("F:0:0:apps/NFC/old.fap\n"),
        }.items():
            with self.subTest(name):
                self.full(change)
        with self.subTest("too much"), mock.patch.object(fu, "MAX_UNPACK", 10):
            self.full(lambda _: None)

    @unittest.skipIf(os.environ.get("FLIPPER_RELEASES"), "uses the made-up releases")
    def test_sends_everything_after_a_rename_or_a_removed_folder(self):
        renamed = {n.replace("nfc.fap", "NFC.fap"): d for n, d in FIRST.items()}
        for files in (renamed, SAME, {**SAME, "apps/NFC": b"a file now"}):
            new = made_up(30, files)
            new.unpack(pathlib.Path(tempfile.mkdtemp(dir=self.home)))
            with mock.patch.object(type(self), "releases", [self.releases[0], new]):
                self.latest = new
                flipper = self.start(self.releases[0])
                target = fu.DATA / "packages" / new.folder.name
                state = fu.load_state()
                with self.assertRaisesRegex(fu.SendAll, "removed|renamed"):
                    fu.plan_quick(state, target, flipper.status())

    def test_waits_for_an_open_app_but_not_for_the_battery(self):
        self.latest = self.releases[1]
        flipper = self.start(self.releases[0])
        danger = [w[0] for w in self.steps()].index("danger") + 1
        flipper = self.stop(*self.releases[:2], danger, "killed after", 0)
        flipper.app, flipper.battery, flipper.stop_at = "NFC", 20, None
        before = tree(flipper.card)
        self.assertRegex(str(self.check()), "app is open")
        self.assertEqual(tree(flipper.card), before)
        flipper.app = None
        self.assertIsNone(self.check())
        self.assert_right()

    def steps(self):
        self.check()
        return self.flipper.log

    def test_checks_the_card_again_before_a_late_install(self):
        """Someone puts other files on the card while the quick package waits there."""
        self.latest = self.releases[1]
        flipper = self.start(self.releases[0])
        state = fu.load_state()
        fu.save_state({**state, "auto": False})
        self.assertIsNone(self.check())
        self.assertEqual(flipper.flashed, [])
        (flipper.card / "Manifest").unlink()
        (flipper.card / "Manifest").write_text("other")
        self.check("install")
        self.assertEqual(flipper.flashed, [self.latest.folder.name])
        self.assertFalse(
            (flipper.card / "update" / (self.latest.folder.name + fu.QUICK)).exists()
        )

    def installed_by_hand_early(self, module=fu):
        """The Mac is gone right after the copy, and a person starts the package."""
        old, new = self.releases[:2]
        self.latest = new
        self.start(old, module)
        fuf = f"/ext/update/{new.folder.name}{fu.QUICK}/update.fuf"
        step = [w[:3] for w in self.steps()].index(("storage", "write", fuf)) + 1
        flipper = self.stop(old, new, step, "killed after", 0, module)
        flipper.flash(fuf)
        self.go_on()
        self.assert_right()

    def test_quick_package_started_from_the_flippers_own_menu(self):
        """Even with other files on the card by then."""
        self.installed_by_hand_early()
        self.latest = self.releases[1]
        for replaced in (False, True):
            with self.subTest(replaced=replaced):
                flipper = self.start(self.releases[0])
                fu.save_state({**fu.load_state(), "auto": False})
                self.check()
                if replaced:
                    for name in ("Manifest", sorted(self.latest.files)[1]):
                        (flipper.card / name).unlink()
                flipper.flash(
                    f"/ext/update/{self.latest.folder.name}{fu.QUICK}/update.fuf"
                )
                self.assertIsNone(self.check())
                self.assert_right()

    def test_repair_sends_only_the_wrong_files(self):
        self.latest = self.releases[0]
        flipper = self.start(self.latest, checked=False)
        self.assertEqual(self.check("repair"), None)
        self.assertEqual(flipper.sent, 0)
        broken = sorted(self.latest.files)[1:4]
        (flipper.card / broken[0]).unlink()
        for name in broken[1:]:
            (flipper.card / name).unlink()
            (flipper.card / name).write_bytes(b"damaged")
        self.check("verify")
        self.assertNotIn("checked", fu.load_state())
        self.assertEqual(flipper.sent, 0)
        self.check("repair")
        self.assert_right()
        self.assertIn("checked", fu.load_state())
        self.assertFalse((flipper.card / "update/repair.tar.gz").exists())

    def test_a_repair_that_is_cut_off_is_not_forgotten(self):
        self.latest = self.releases[0]
        name = sorted(self.latest.files)[1]

        def damaged():
            flipper = self.start(self.latest)
            (flipper.card / name).unlink()
            return flipper

        flipper = damaged()
        flipper.app = "NFC"
        self.assertRegex(str(self.check("repair")), "app is open")
        self.assertNotIn("checked", fu.load_state())
        flipper = damaged()
        self.assertIsNone(self.check("repair"))
        steps = flipper.log
        first = steps.index(("save",)) + 1
        for step in range(first, len(steps) + 1):
            for how in ("killed before", "killed after", "cable during", "refused"):
                if steps[step - 1] == ("save",) and "killed" not in how:
                    continue
                with self.subTest(step=step, what=steps[step - 1][:3], how=how):
                    flipper = damaged()
                    flipper.stop_at, flipper.how = step, how
                    self.check("repair")
                    if tree(flipper.card).get(name) != self.latest.files[name]:
                        if (step, how) != (first, "killed before"):
                            self.assertNotIn("checked", fu.load_state())
                    flipper.stop_at, flipper.unplugged = None, False
                    self.check("repair")
                    self.assert_right()
                    self.assertIn("checked", fu.load_state())

    def test_the_last_full_package_stays_for_going_back(self):
        self.latest = self.releases[0]
        full = self.releases[0]
        flipper = self.start(full)
        for release in self.releases[1:]:
            self.latest = release
            target = fu.DATA / "packages" / release.folder.name
            if not target.exists():
                shutil.copytree(release.folder, target)
            self.assertIsNone(self.check())
            self.assert_right()
        packages = [path.name for path in (flipper.card / "update").iterdir()]
        self.assertEqual(packages, [full.folder.name])
        flipper.flash(f"/ext/update/{full.folder.name}/update.fuf")
        self.assert_right(full)


if __name__ == "__main__":
    unittest.main()
