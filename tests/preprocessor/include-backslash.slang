// Regression test: a quote-form `#include` path may use Windows-style
// backslash separators. The path is taken from the token verbatim and is
// never escape-decoded, so a path component that merely looks like an
// invalid escape (here `\utility`, `\Unicode` and `\xf0`) must not be
// rejected with an invalid-string-escape error while the path is lexed.
//
// The included files do not exist, so the expected outcome on every
// platform is ordinary include resolution failure.
//
//DIAGNOSTIC_TEST:SIMPLE(diag=CHECK):

// A component starting with `\u` used to raise
// "error 10008: invalid string escape: \u must be followed by 4 hex digits".
#include "rtx\utility\common.slangh"
//CHECK: include file not found
//CHECK: failed to find include file 'rtx\utility\common.slangh'

// `\U` and `\x` forms must not raise the invalid-escape errors either.
#include "shaders\Unicode\theme.slangh"
//CHECK: include file not found
//CHECK: failed to find include file 'shaders\Unicode\theme.slangh'

#include "data\xf0\pixels.slangh"
//CHECK: include file not found
//CHECK: failed to find include file 'data\xf0\pixels.slangh'
