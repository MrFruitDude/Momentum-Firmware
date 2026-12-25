from SCons.Tool.cxx import iscplusplus


def exists():
    return True


def _linker(source, target, env, for_signature):
    # Same choice as SCons makes without ccache, so the result is the same too
    return "$CXX_NOCACHE" if iscplusplus(source) else "$CC_NOCACHE"


def generate(env):
    if env.WhereIs("ccache"):
        env["CCACHE"] = "ccache"
        env["CC_NOCACHE"] = env["CC"]
        env["CC"] = "$CCACHE $CC_NOCACHE"
        env["CXX_NOCACHE"] = env["CXX"]
        env["CXX"] = "$CCACHE $CXX_NOCACHE"
        # Tricky place: linking is done with CC or CXX
        # Using ccache breaks it
        env["CCACHE_LINKER"] = _linker
        env["LINK"] = "$CCACHE_LINKER"
        env.AppendUnique(COMPILATIONDB_OMIT_BINARIES=["ccache"])
