%{
#include "parser.tab.h"
#include <string.h>
%}
%option noyywrap

%%

"int"|"char"|"void"       { return TYPE; }
[a-zA-Z_][a-zA-Z0-9_]*    { yylval.str = strdup(yytext); return IDENTIFIER; }
"("                       { return LPAREN; }
")"                       { return RPAREN; }
"{"                       { return LBRACE; }
"}"                       { return RBRACE; }
[ \t\n]                   ; // Ignore whitespace
.                         { return yytext[0]; } // Catch-all

%%
