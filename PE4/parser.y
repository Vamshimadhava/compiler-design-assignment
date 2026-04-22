%{
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include "symtab.h"

extern int yylineno;
extern int yycol;
extern char *yytext;
int yylex();
void yyerror(const char *s);

char current_type[20] = "int";

%}

%union {
    char *str;
    int ival;
    double fval;
    struct {
        double val;
        char type[10];
    } expr_res;
}

%token <str> TYPE ID
%token <ival> INT_NUM
%token <fval> FLOAT_NUM

%type <expr_res> expression

%left '+' '-'
%left '*' '/'

%%
program:
      program statement
    | /* empty */
    ;

statement:
      declaration
    | assignment
    | error ';' { yyerrok; }
    ;

declaration:
      TYPE { strcpy(current_type, $1); } id_list ';'
    ;

id_list:
      ID 
      {
          declare_symbol($1, current_type, yylineno);
      }
    | id_list ',' ID
      {
          declare_symbol($3, current_type, yylineno);
      }
    ;

assignment:
      ID '=' expression ';'
      {
          update_symbol_value($1, $3.val, $3.type, yylineno);
      }
    ;

expression:
      expression '+' expression
      {
          if(strcmp($1.type, "float") == 0 || strcmp($3.type, "float") == 0) {
              strcpy($$.type, "float");
          } else {
              strcpy($$.type, "int");
          }
          $$.val = $1.val + $3.val;
      }
    | expression '-' expression
      {
          if(strcmp($1.type, "float") == 0 || strcmp($3.type, "float") == 0) {
              strcpy($$.type, "float");
          } else {
              strcpy($$.type, "int");
          }
          $$.val = $1.val - $3.val;
      }
    | expression '*' expression
      {
          if(strcmp($1.type, "float") == 0 || strcmp($3.type, "float") == 0) {
              strcpy($$.type, "float");
          } else {
              strcpy($$.type, "int");
          }
          $$.val = $1.val * $3.val;
      }
    | expression '/' expression
      {
          if(strcmp($1.type, "float") == 0 || strcmp($3.type, "float") == 0) {
              strcpy($$.type, "float");
          } else {
              strcpy($$.type, "int");
          }
          if ($3.val != 0) {
              $$.val = $1.val / $3.val;
          } else {
              printf("Error Line %d: Division by zero.\n", yylineno);
              $$.val = 0;
          }
      }
    | '(' expression ')'
      {
          $$ = $2;
      }
    | ID
      {
          Symbol *sym = lookup_symbol($1);
          if (sym == NULL || !sym->is_declared) {
              printf("Error Line %d: Variable '%s' not declared.\n", yylineno, $1);
              $$.val = 0.0;
              strcpy($$.type, "int");
          } else {
              $$.val = sym->value;
              strcpy($$.type, sym->type);
          }
      }
    | INT_NUM
      {
          $$.val = (double)$1;
          strcpy($$.type, "int");
      }
    | FLOAT_NUM
      {
          $$.val = $1;
          strcpy($$.type, "float");
      }
    ;

%%

void yyerror(const char *s) {
    // Suppress generic syntax errors
}

int main() {
    init_symtab();
    yyparse();
    display_symtab();
    return 0;
}
