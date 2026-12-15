// Diagnostic test for malformed escape sequences in string literals.
//
// The grammar of an escape sequence is checked where the escape is decoded,
// not during lexing, so that a quoted token which is never escape-decoded
// (such as the path of a quote-form `#include`) is not rejected over its
// "escape" text. Unlike a character literal, a string literal has no
// single-character constraint; value constraints on a decoded escape are
// covered in string-literal-errors-value.slang.
//
// See docs/language-reference/expressions-literal.md for the literal format.
//
//DIAGNOSTIC_TEST:SIMPLE(diag=CHECK):

void main()
{
    // A '\u' escape requires exactly 4 hex digits.
    String a = "\u12";
    //CHECK: \u must be followed by 4 hex digits

    // A '\U' escape requires exactly 8 hex digits.
    String b = "\U1234";
    //CHECK: \U must be followed by 8 hex digits

    // A '\x' escape requires at least one hex digit.
    String c = "\x";
    //CHECK: invalid string escape: '\x'

    // The braced forms require at least one hex digit between the braces.
    String d = "\x{}";
    //CHECK: invalid string escape: '\x{}'

    String e = "\u{}";
    //CHECK: invalid string escape: '\u{}'

    // A braced escape must be terminated with a closing brace.
    String f = "\u{12";
    //CHECK: invalid string escape: '\u{12'

    // A '\u' escape takes exactly 4 hex digits; a longer digit run is invalid,
    // not a shorter escape followed by literal digits.
    String g = "\u12345";
    //CHECK: \u must be followed by 4 hex digits

    // A '\U' escape takes exactly 8 hex digits.
    String h = "\U000000105";
    //CHECK: \U must be followed by 8 hex digits
}
