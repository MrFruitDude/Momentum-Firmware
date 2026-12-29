"""Builds the main firmware from its machine code in machine/ (see machine/ReadMe.md)."""

import subprocess

from fbt.machine_image import (
    IMAGE_FILE,
    INPUTS_FILE,
    MACHINE_ROOT,
    SYMBOLS_FILE,
    Image,
    changed_inputs,
    read_inputs,
)
from SCons.Action import Action
from SCons.Builder import Builder


def _machine_emitter(target, source, env):
    header = env.File("${LIB_DIST_DIR}/../toolbox/version.inc.h")
    # Some inputs are made by the build, so they have to be there before the check
    made = [f"#/{path}" for path, _ in read_inputs(env.Dir("#").abspath)]
    env.Depends(target, [env.File(path) for path in [*made, f"#/{INPUTS_FILE}"]])
    return target, [env.File(f"#/{IMAGE_FILE}"), env.File(f"#/{SYMBOLS_FILE}"), header]


def _write_elf(target, source, env):
    root = env.Dir("#").abspath
    if changed := changed_inputs(root):
        print(
            f"{MACHINE_ROOT}/ is outdated, {len(changed)} of its sources changed"
            f" (first: {changed[0]}). Make it again as described in"
            f" {MACHINE_ROOT}/ReadMe.md, or build with MACHINE=0."
        )
        return 1
    image = Image.read(root)
    with open(source[2].abspath) as f:
        image.set_version(f.read())
    with open(target[0].abspath, "wb") as f:
        f.write(image.to_elf())
    return 0


def _write_link_flags(target, source, env):
    """For scripts/machine_code.py, it links with the same options and compares the names."""
    with open(f"{target[0].abspath}.flags", "w", newline="\n") as f:
        for flag in env.subst_list("$LINKFLAGS", target=target, source=source)[0]:
            f.write(f"{flag}\n")
    text = subprocess.run(
        ["arm-none-eabi-nm", target[0].abspath],
        check=True,
        capture_output=True,
        text=True,
        env=env["ENV"],
    ).stdout
    with open(f"{target[0].abspath}.names", "w", newline="\n") as f:
        f.write("".join(f"{line.split()[-1]}\n" for line in text.splitlines()))
    return 0


def generate(env):
    if not env["VERBOSE"]:
        env.SetDefault(MACHINECOMSTR="\tMACHINE\t${TARGET}")
    env.SetDefault(WRITE_LINK_FLAGS=Action(_write_link_flags, None))
    env.Append(
        BUILDERS={
            "MachineCode": Builder(
                action=Action(_write_elf, "${MACHINECOMSTR}"),
                emitter=_machine_emitter,
                suffix=".elf",
            ),
        }
    )


def exists(env):
    return True
