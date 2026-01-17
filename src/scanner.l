%{
#include <stdio.h>
%}
%option noyywrap

%%

"int"        { printf("TYPE "); }
"char"       { printf("TYPE "); }
"void"       { printf("TYPE "); }
"float"      { printf("TYPE "); }
"double"     { printf("TYPE "); }
[a-zA-Z_][a-zA-Z0-9_]*  { printf("IDENTIFIER "); }
"("          { printf("LPAREN "); }
")"          { printf("RPAREN "); }
"{"          { printf("LBRACE "); }
"}"          { printf("RBRACE "); }
";"          { printf("SEMICOLON "); }
[ \t\n]      ; /* Ignore */
.            ; /* Ignore all else */

%%

/* No main needed - we link with another .c file later */
