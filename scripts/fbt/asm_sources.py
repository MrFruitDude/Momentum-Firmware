"""Where the assembly sources of the main firmware are, and how they are matched to C."""

import hashlib
import os

ASM_ROOT = "asm"
HAND_ROOT = "asm/hand"
INPUTS_FILE = "asm/inputs.sha256"
# Compiled differently when other apps are selected (FW_CFG_*, APP_* macros)
APP_SET_DEPENDENT = ("applications/", "lib/nfc/nfc.c", "lib/nfc/nfc_mock.c")


def asm_path(source: str) -> str:
    return f"{ASM_ROOT}/{source}.s"


def content_hash(path: str) -> str:
    with open(path, "rb") as f:
        return hashlib.sha256(f.read()).hexdigest()


def write_inputs(paths) -> None:
    with open(INPUTS_FILE, "w") as f:
        for path in sorted(paths):
            f.write(f"{content_hash(path)}  {path}\n")


def changed_inputs(root: str = ".") -> list[str]:
    """C sources, headers and build settings that changed after asm/ was made."""
    changed = []
    with open(os.path.join(root, INPUTS_FILE)) as f:
        for line in f:
            digest, path = line.rstrip("\n").split("  ", 1)
            full = os.path.join(root, path)
            if not os.path.exists(full) or content_hash(full) != digest:
                changed.append(path)
    return changed
