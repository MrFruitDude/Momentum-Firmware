import hashlib
import io
import pathlib
import tarfile
import tempfile
import unittest

import make_update_json


def package(folder: pathlib.Path, names) -> pathlib.Path:
    path = folder / "package.tgz"
    with tarfile.open(path, "w:gz") as archive:
        for name in names:
            info = tarfile.TarInfo(f"f7-update-mntm-f001/{name}")
            info.size = 1
            archive.addfile(info, io.BytesIO(b"x"))
    return path


class Describe(unittest.TestCase):
    def setUp(self):
        folder = tempfile.TemporaryDirectory()
        self.addCleanup(folder.cleanup)
        self.folder = pathlib.Path(folder.name)

    def test_describes_a_complete_package(self):
        path = package(self.folder, make_update_json.REQUIRED)
        info = make_update_json.describe("mntm-f001", "a" * 40, path)
        self.assertEqual(info["package"], "package.tgz")
        self.assertEqual(info["size"], path.stat().st_size)
        self.assertEqual(info["sha256"], hashlib.sha256(path.read_bytes()).hexdigest())

    def test_refuses_an_incomplete_package(self):
        path = package(self.folder, make_update_json.REQUIRED - {"updater.bin"})
        with self.assertRaisesRegex(SystemExit, "updater.bin"):
            make_update_json.describe("mntm-f001", "a" * 40, path)


if __name__ == "__main__":
    unittest.main()
