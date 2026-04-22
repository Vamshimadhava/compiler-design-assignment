%{
#include <stdio.h>
#include <stdlib.h>
#include "ast.h"

int yylex();
void yyerror(const char* s);

extern int yylineno;
FILE* output_file;
%}

%union {
    int ival;
    char* str;
    struct ASTNode* node;
}

%token <str> ID
%token <ival> NUM

%type <node> expr

%left '+' '-'
%left '*' '/'

%%

input:
      /* empty */
    | input line
    ;

line:
      '\n'
    | expr '\n'
      {
          printf("AST Postorder (RPN): ");
          print_postorder($1);
          printf("\n");
          free_ast($1);
      }
    | error '\n' { yyerrok; }
    ;

expr:
      expr '+' expr { $$ = create_op_node('+', $1, $3); }
    | expr '-' expr { $$ = create_op_node('-', $1, $3); }
    | expr '*' expr { $$ = create_op_node('*', $1, $3); }
    | expr '/' expr { $$ = create_op_node('/', $1, $3); }
    | '(' expr ')'  { $$ = $2; }
    | ID            { $$ = create_id_node($1); }
    | NUM           { $$ = create_num_node($1); }
    ;

%%

void yyerror(const char* s) {
    // printf("Syntax Warning: %s at line %d\n", s, yylineno);
}

int main() {
    printf("Evaluating Custom Test Expressions...\n");
    yyparse();
    return 0;
}
