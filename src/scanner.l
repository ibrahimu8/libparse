%{
#include "parser.tab.h"
#include <string.h>
#include <stdlib.h>
%}
%option noyywrap

%%

"int"|"char"|"void"       { return TYPE; }
"return"                  { return RETURN; }
[a-zA-Z_][a-zA-Z0-9_]*    { yylval.str = strdup(yytext); return IDENTIFIER; }
[0-9]+                    { yylval.num = atoi(yytext); return NUMBER; }
"("                       { return LPAREN; }
")"                       { return RPAREN; }
"{"                       { return LBRACE; }
"}"                       { return RBRACE; }
";"                       { return SEMICOLON; }
[ \t\n]                   ;
.                         { return yytext[0]; }

%%
