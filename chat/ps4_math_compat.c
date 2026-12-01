/*
 * Linux-hosted Zig/FreeBSD cross-build compatibility for OpenOrbis.
 *
 * The FreeBSD math headers used by this toolchain emit calls to __isinf
 * and __isfinite, but OpenOrbis libm does not export those symbols.
 * Keep the wrappers local to the PS4 executable. The builtins avoid libc
 * dependencies and test IEEE-754 classification without changing the ABI.
 *
 * This is a build-environment workaround, not a verified PS4 runtime fix.
 */
int __isinf(double value)
{
    return __builtin_isinf(value);
}

int __isfinite(double value)
{
    return __builtin_isfinite(value);
}
