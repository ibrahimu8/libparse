%{
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include "libparse.h"

extern int yylex(void);
void yyerror(const char *s) {
    fprintf(stderr, "Parser Error: %s\n", s);
}

DepGraph g;
char current_function[64] = "";
%}

%union {
    char *str;
    int  num;
}
%token <str> IDENTIFIER
%token <num> NUMBER
%token TYPE LPAREN RPAREN LBRACE RBRACE RETURN SEMICOLON

%type <num> expression

%start program

%%

program:
    functions
    ;

functions:
    function
    | functions function
    ;

function:
    TYPE IDENTIFIER LPAREN RPAREN LBRACE
    {
        graph_add_function(&g, $2);
        strcpy(current_function, $2);
        free($2);
    }
    statements RBRACE
    {
        strcpy(current_function, "");
    }
    ;

statements:
    | statements statement
    ;

statement:
    RETURN expression SEMICOLON
    | IDENTIFIER LPAREN RPAREN SEMICOLON
    {
        if (strlen(current_function) > 0) {
            graph_add_dependency(&g, current_function, $1);
        }
        free($1);
    }
    ;

expression:
    NUMBER
    ;

%%
