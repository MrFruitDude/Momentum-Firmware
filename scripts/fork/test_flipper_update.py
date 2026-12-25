import hashlib
import io
import json
import pathlib
import tarfile
import tempfile
import unittest
from unittest import mock

import flipper_update as fu

COMMIT = "ab12cd34" + "0" * 32


def tar(entries, mode="w:gz"):
    out = io.BytesIO()
    with tarfile.open(fileobj=out, mode=mode) as archive:
        for name, data in entries.items():
            info = tarfile.TarInfo(name)
            if data is None:
                info.type = tarfile.DIRTYPE
            else:
                info.size = len(data)
            archive.addfile(info, io.BytesIO(data or b""))
    return out.getvalue()


def make_release(version="mntm-f012", commit=COMMIT, extra=None):
    top = f"f7-update-{version}"
    resources = tar({"Manifest": b"list", "apps/NFC/nfc.fap": b"app"})
    files = {
        top: None,
        f"{top}/update.fuf": b"fuf",
        f"{top}/firmware.dfu": version.encode(),
    }
    files[f"{top}/resources.tar.gz"] = resources
    files.update(extra or {})
    package = tar(files)
    return package, {
        "version": version,
        "commit": commit,
        "package": f"flipper-z-f7-update-{version}.tgz",
        "size": len(package),
        "sha256": hashlib.sha256(package).hexdigest(),
    }


class FakeFlipper:
    """Answers the flipctl commands the updater uses, from a dict of files."""

    def __init__(self):
        self.connected = True
        self.commit = "e1784e74"
        self.app = None
        self.battery = "100"
        self.fork = "Momentum"
        self.files = {"/ext/update/f7-update-mntm-012/update.fuf": b"official"}
        self.writes = []

    def __call__(self, *args, timeout=None):
        if args[0] == "ports":
            return ["/dev/cu.usbmodemflip_Test1"] if self.connected else []
        if args[0] == "status":
            return {
                "app": self.app,
                "battery": {"percent": self.battery},
                "firmware": {"commit": self.commit, "fork": self.fork},
            }
        action, path = args[1], args[2]
        if action == "list":
            entries = {}
            for name, data in self.files.items():
                if name.startswith(path + "/"):
                    first, _, rest = name[len(path) + 1 :].partition("/")
                    entries[first] = {
                        "name": first,
                        "type": "folder" if rest else "file",
                    }
                    if not rest and "--md5" in args:
                        entries[first]["md5"] = hashlib.md5(data).hexdigest()
            if not entries:
                raise fu.Wait(f"{path} does not exist.")
            return {"entries": list(entries.values())}
        if action == "write":
            assert path not in self.files, "flipctl never overwrites"
            self.files[path] = pathlib.Path(args[4]).read_bytes()
            self.writes.append(path)
        if action == "delete":
            gone = [n for n in self.files if n == path or n.startswith(path + "/")]
            assert gone, f"{path} does not exist"
            for name in gone:
                del self.files[name]


class Updater(unittest.TestCase):
    def setUp(self):
        folder = tempfile.TemporaryDirectory()
        self.addCleanup(folder.cleanup)
        self.flipper = FakeFlipper()
        self.notes = []
        self.publish()
        for name, value in {
            "DATA": pathlib.Path(folder.name),
            "flipctl": self.flipper,
            "fetch": lambda name, limit: self.web[name],
            "notify": self.notes.append,
            "log": lambda message: None,
        }.items():
            patch = mock.patch.object(fu, name, value)
            patch.start()
            self.addCleanup(patch.stop)

    def publish(self, *args, **kwargs):
        package, self.release = make_release(*args, **kwargs)
        self.web = {
            "update.json": json.dumps(self.release),
            self.release["package"]: package,
        }

    def finish_install(self):
        self.flipper.commit = self.release["commit"][:8]
        self.flipper.files.update(
            {"/ext/Manifest": b"list", "/ext/apps/NFC/nfc.fap": b"app"}
        )

    def check(self):
        state = fu.load_state()
        fu.check(state)
        return fu.load_state()

    def test_copies_a_new_release_with_the_manifest_last(self):
        state = self.check()
        self.assertEqual(state["waiting"]["version"], "mntm-f012")
        self.assertEqual(
            self.flipper.writes[-1], "/ext/update/f7-update-mntm-f012/update.fuf"
        )
        self.assertEqual(len(self.notes), 1)

    def test_does_nothing_without_a_flipper(self):
        self.flipper.connected = False
        self.assertEqual(self.check(), {})

    def test_waits_for_a_good_moment(self):
        for name, value in {"app": "NFC", "battery": "49", "fork": "Official"}.items():
            with self.subTest(name), mock.patch.object(self.flipper, name, value):
                with self.assertRaises(fu.Wait):
                    self.check()
        self.assertEqual(self.flipper.writes, [])

    def test_offers_a_release_once_even_after_going_back(self):
        self.check()
        self.finish_install()
        self.assertEqual(self.check()["installed"], "mntm-f012")
        self.flipper.commit = "e1784e74"
        self.flipper.writes.clear()
        self.assertNotIn("waiting", self.check())
        self.assertEqual(self.flipper.writes, [])
        self.publish("mntm-f013", "cd" * 20)
        self.assertEqual(self.check()["waiting"]["version"], "mntm-f013")

    def test_reports_missing_files_but_still_takes_the_next_release(self):
        self.check()
        self.finish_install()
        del self.flipper.files["/ext/apps/NFC/nfc.fap"]
        with self.assertRaisesRegex(fu.Problem, "/ext/apps/NFC/nfc.fap"):
            self.check()
        self.publish("mntm-f013", "cd" * 20)
        self.assertEqual(self.check()["waiting"]["version"], "mntm-f013")

    def test_continues_a_copy_that_was_cut_off(self):
        folder = "/ext/update/f7-update-mntm-f012"
        self.flipper.files[f"{folder}/firmware.dfu"] = b"half"
        self.check()
        self.assertEqual(self.flipper.files[f"{folder}/firmware.dfu"], b"mntm-f012")

    def test_refuses_a_damaged_download(self):
        self.web[self.release["package"]] = b"x" * self.release["size"]
        with self.assertRaisesRegex(fu.Wait, "checksum"):
            self.check()
        self.assertEqual(self.flipper.writes, [])

    def test_refuses_files_outside_the_package_folder(self):
        for name in (
            "../evil",
            "f7-update-mntm-f012/..",
            "f7-update-mntm-f012/a/b",
            "/etc/x",
        ):
            with self.subTest(name):
                self.publish(extra={name: b"x"})
                with self.assertRaisesRegex(fu.Problem, "unexpected entry"):
                    self.check()

    def test_refuses_an_odd_release_file(self):
        for key, value in {
            "version": "mntm-f012/../..",
            "package": "other.tgz",
            "commit": "ab12cd34",
            "sha256": "",
            "size": fu.MAX_SIZE + 1,
        }.items():
            with self.subTest(key), self.assertRaises(fu.Problem):
                fu.parse_release(json.dumps({**self.release, key: value}))

    def test_keeps_two_of_its_packages_and_every_other_firmware(self):
        for number in (12, 13, 14):
            self.publish(f"mntm-f{number:03}", f"{number:02x}" * 20)
            self.check()
            self.finish_install()
            self.check()
        folders = {
            name.split("/")[3] for name in self.flipper.files if "/update/" in name
        }
        self.assertEqual(
            folders,
            {"f7-update-mntm-012", "f7-update-mntm-f013", "f7-update-mntm-f014"},
        )


if __name__ == "__main__":
    unittest.main()
