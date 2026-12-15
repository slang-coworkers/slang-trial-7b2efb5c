// Diagnostic test for malformed escape sequences in character literals.
//
// These are diagnosed when the literal's value is decoded (by
// getCharLiteralValue), not during lexing. The decode of an initializer
// inside a function body only runs when the file has no lexer-phase
// errors, so these must be the only errors present to be observed.
// Lexer-phase character literal errors live in char-literal-errors.slang.
//
// See docs/language-reference/expressions-literal.md for the literal format.
//
//DIAGNOSTIC_TEST:SIMPLE(diag=CHECK):

void main()
{
    // A '\x' escape value must fit in 32 bits; this one has nine hex digits
    // and overflows, so it is rejected as an invalid escape.
    uint a = '\x100000000';
    //CHECK: invalid string escape: '\x100000000'

    // A '\u' escape requires exactly 4 hex digits.
    uint d = '\u12';
    //CHECK: \u must be followed by 4 hex digits

    // A '\U' escape requires exactly 8 hex digits.
    uint e = '\U1234';
    //CHECK: \U must be followed by 8 hex digits

    // A '\x' escape requires at least one hex digit.
    uint f = '\x';
    //CHECK: invalid string escape: '\x'

    // The braced forms require at least one hex digit between the braces.
    uint g = '\x{}';
    //CHECK: invalid string escape: '\x{}'

    uint h = '\u{}';
    //CHECK: invalid string escape: '\u{}'

    // A braced escape must be terminated with a closing brace.
    uint i = '\u{12';
    //CHECK: invalid string escape: '\u{12'
}
