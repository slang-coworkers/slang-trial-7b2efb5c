// Diagnostic test for malformed character literals rejected during lexing.
//
// These are the cases the lexer itself can reject: a character literal that
// cannot hold exactly one character. A malformed escape sequence inside a
// correctly sized character literal is instead diagnosed when the literal's
// value is decoded; those cases live in char-literal-errors-value.slang.
//
// See docs/language-reference/expressions-literal.md for the literal format.
//
//DIAGNOSTIC_TEST:SIMPLE(diag=CHECK):

void main()
{
    // An empty character literal has no character value.
    uint a = '';
    //CHECK: illegal character literal

    // A character literal must hold exactly one character.
    uint b = 'ab';
    //CHECK: illegal character literal

    // '\q' is not a known escape, so '\' and 'q' are lexed as two separate
    // characters, which is too many for a character literal.
    uint c = '\q';
    //CHECK: illegal character literal
}
