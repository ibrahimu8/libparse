%{
#include<stdio.h>
#include<stdlib.h>
#include<string.h>

extern int yylex(void);
void yyerror(const char*s) {
fprintf(stderr, "Parser Error: %s\n", s);
}
%}

/* BISON DECLARATIONS */
%union{
char *str;
}
%token<str> IDENTIFIER
%token TYPE LPAREN RPAREN LBRACE RBRACE
%start program

%%

/* GRAMMAR RULES */
program:
TYPE IDENTIFIER LPAREN RPAREN LBRACE RBRACE
{
printf("Found function: %s\n", $2);
free($2);
}
;

%%

int main() {
printf("Parser starting. Looking for a function.\n");
yyparse();
printf("Parser finished.\n");
return 0;
}
