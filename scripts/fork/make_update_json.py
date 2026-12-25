#!/usr/bin/env python3
"""Describe a built update package, so the updater can find it and check it."""

import argparse
import hashlib
import json
import pathlib
import tarfile

REQUIRED = {"update.fuf", "firmware.dfu", "radio.bin", "updater.bin"}


def describe(version: str, commit: str, package: pathlib.Path) -> dict:
    with tarfile.open(package) as archive:
        names = {pathlib.PurePosixPath(m.name).name for m in archive if m.isfile()}
    missing = REQUIRED - names
    if missing:
        raise SystemExit(f"{package.name} is missing {', '.join(sorted(missing))}")
    data = package.read_bytes()
    return {
        "version": version,
        "commit": commit,
        "package": package.name,
        "size": len(data),
        "sha256": hashlib.sha256(data).hexdigest(),
    }


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--version", required=True)
    parser.add_argument("--commit", required=True)
    parser.add_argument("--package", required=True, type=pathlib.Path)
    parser.add_argument("--output", required=True, type=pathlib.Path)
    args = parser.parse_args()
    info = describe(args.version, args.commit, args.package)
    args.output.write_text(json.dumps(info, indent=2) + "\n")


if __name__ == "__main__":
    main()
