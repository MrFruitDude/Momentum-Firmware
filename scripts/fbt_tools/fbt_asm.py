"""Builds the main firmware from the assembly sources in asm/ (see asm/ReadMe.md)."""

import os

from fbt.asm_sources import ASM_ROOT, asm_path, changed_inputs
from SCons.Errors import UserError
from SCons.Tool import createObjBuilders

# Compiled differently when other apps are selected (FW_CFG_*, APP_* macros)
_APP_SET_DEPENDENT = ("applications/", "lib/nfc/nfc.c", "lib/nfc/nfc_mock.c")
_SUFFIXES = (".c", ".cpp", ".cc")
_available = None


def _asm_available(root):
    """Checked once for a build. Outdated files must never get into the firmware."""
    global _available
    if _available is None:
        if changed := changed_inputs(root):
            raise UserError(
                f"{ASM_ROOT}/ is outdated, {len(changed)} of its sources changed"
                f" (first: {changed[0]}). Build with ASM=0, or make it again as"
                f" described in {ASM_ROOT}/ReadMe.md."
            )
        _available = True
    return _available


def _use_asm(target, source, env):
    if not env.get("USE_ASM_SOURCES") or len(source) != 1:
        return target, source
    if "/.extapps/" in target[0].path:
        return target, source
    c_path = source[0].srcnode().path
    if c_path.startswith(_APP_SET_DEPENDENT) and not env.get("USE_ASM_APPS"):
        return target, source
    # SConscripts run in their own folders, so no relative paths here
    root = env.Dir("#").abspath
    path = asm_path(c_path)
    if os.path.exists(os.path.join(root, path)) and _asm_available(root):
        return target, [env.File(f"#/{path}")]
    return target, source


def generate(env):
    static_obj, _ = createObjBuilders(env)
    for suffix in _SUFFIXES:
        previous = static_obj.emitter[suffix]

        def emitter(target, source, env, previous=previous):
            # The compilation database keeps the C command
            for step in previous if isinstance(previous, list) else [previous]:
                target, source = step(target, source, env)
            return _use_asm(target, source, env)

        static_obj.emitter[suffix] = emitter


def exists(env):
    return True
