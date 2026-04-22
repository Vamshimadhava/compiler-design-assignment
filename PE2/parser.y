%{
#include <stdio.h>
#include <stdlib.h>

extern int yylineno;
extern char *yytext;
int yylex();
void yyerror(const char *s);
%}

%token TYPE ID NUM IF ELSE DO WHILE
%token RELOP
%token PLUS MINUS MUL DIV
%token ASSIGN

%right ASSIGN          
%left RELOP            
%left PLUS MINUS
%left MUL DIV         

%nonassoc LOWER_THAN_ELSE
%nonassoc ELSE


%%

program:
    statements
    ;

statements:
      statements statement
    | statement
    ;

statement:
      declaration
    | if_stmt
    | do_stmt
    | block
    | expression ';'
    ;

declaration:
    TYPE id_list ';'
    ;

id_list:
      id_list ',' ID
    | ID
    ;

if_stmt:
      IF '(' expression ')' statement %prec LOWER_THAN_ELSE
    | IF '(' expression ')' statement ELSE statement
    ;

do_stmt:
    DO statement WHILE '(' expression ')' ';'
    ;

block:
    '{' statements '}'
    ;

expression:
      ID ASSIGN expression
    | expression PLUS expression
    | expression MINUS expression
    | expression MUL expression
    | expression DIV expression
    | expression RELOP expression
    | '(' expression ')'
    | ID
    | NUM
    ;

%%

void yyerror(const char *s)
{
    printf("Syntax error at line %d, token %s: %s\n", yylineno, yytext, s);
}

int main()
{
    if(yyparse()==0)
        printf("Syntax valid\n");
}