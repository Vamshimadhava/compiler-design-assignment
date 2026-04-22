%{
#include <stdio.h>
#include <stdlib.h>

extern int yylineno;
extern char *yytext;
int yylex();
void yyerror(const char *s);
%}

/* 1. TOKENS DEFINITIONS */
%token TYPE ID NUM IF ELSE DO WHILE FOR SWITCH CASE DEFAULT BREAK
%token RELOP AND OR INC DEC
%token PLUS MINUS MUL DIV ASSIGN

/* 2. PRECEDENCE RULES */
%right ASSIGN
%left OR
%left AND
%left RELOP
%left PLUS MINUS
%left MUL DIV
%right INC DEC
%nonassoc LOWER_THAN_ELSE
%nonassoc ELSE

%%

/* 3. GRAMMAR RULES */

program:
    statements
    ;

statements:
      statements statement

    | statement
    ;

statement:
      declaration ';'
    | if_stmt
    | while_stmt

    | do_stmt
    | for_stmt
    | switch_stmt

    | block
    | expression ';'
    | BREAK ';'

    | ';' 
    ;

/* Variable & Array Declarations */
declaration:
    TYPE init_id_list
    ;

init_id_list:
      init_id_list ',' init_id
    | init_id
    ;

init_id:
      ID                         

    | ID ASSIGN expression       
    | ID dim_list                
    | ID dim_list ASSIGN '{' init_id_list '}' 
    ;

dim_list:
      dim_list '[' expression ']'

    | '[' expression ']'
    ;

/* Control Structures */
if_stmt:
      IF '(' expression ')' statement %prec LOWER_THAN_ELSE
    | IF '(' expression ')' statement ELSE statement
    ;

while_stmt:
    WHILE '(' expression ')' statement
    ;

do_stmt:
    DO statement WHILE '(' expression ')' ';'
    ;

for_stmt:
    FOR '(' opt_expr_list ';' opt_expr ';' opt_expr_list ')' statement
    ;

opt_expr_list:
      expr_list

    | /* empty */
    ;

expr_list:
      expr_list ',' expression
    | expression
    ;

opt_expr: 
    expression 

    | /* empty */ 
    ;

switch_stmt:
    SWITCH '(' expression ')' '{' case_elements '}'
    ;

case_elements:
      case_elements case_element
    | case_element
    ;

case_element:
      CASE expression ':' statements

    | DEFAULT ':' statements
    ;

block: 
    '{' statements '}' 
    | '{' '}' 
    ;

/* Expressions */
expression:
      ID ASSIGN expression

    | ID dim_list ASSIGN expression
    | expression PLUS expression
    | expression MINUS expression

    | expression MUL expression
    | expression DIV expression
    | expression RELOP expression

    | expression AND expression
    | expression OR expression
    | expression INC

    | expression DEC
    | INC expression
    | DEC expression

    | '(' expression ')'
    | ID
    | ID dim_list                
    | NUM
    ;

%%

/* 4. C CODE SECTION */

void yyerror(const char *s)
{
    printf("Syntax error at line %d, token %s: %s\n", yylineno, yytext, s);
}

int main()
{
    if(yyparse()==0)
        printf("Syntax valid\n");
    return 0;
}
