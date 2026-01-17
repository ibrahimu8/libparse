%{
#include <stdio.h>
%}
%option noyywrap

%%

"int"|"char"|"void"|"float"|"double"   { printf("TYPE "); }
[a-zA-Z_][a-zA-Z0-9_]*                 { printf("IDENTIFIER "); }
"("                                    { printf("LPAREN "); }
")"                                    { printf("RPAREN "); }
"{"                                    { printf("LBRACE "); }
"}"                                    { printf("RBRACE "); }
";"                                    { printf("SEMICOLON "); }
[ \t\n]                                ; /* Ignore whitespace */
.                                      ; /* Ignore everything else */

%%

/* int main() { ... } optional, but noyywrap handles it */
