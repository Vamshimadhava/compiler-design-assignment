%{
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

int yylex();
void yyerror(const char *s);

int temp_count = 0;

char* new_temp() {
    char *t = (char*)malloc(10);
    sprintf(t, "t%d", temp_count++);
    return t;
}

void emit(const char *op, const char *arg1, const char *arg2, const char *result) {
    printf("(%s, %s, %s, %s)\n", op, arg1, arg2 ? arg2 : "null", result);
}
%}

%union {
    char *str;
}

%token <str> ID NUM
%type  <str> expr

%right '='
%left '+' '-'
%left '*' '/'

%%

program:
      program stmt
    | /* empty */
    ;

stmt:
      ID '=' expr ';'
      {
          emit("=", $3, NULL, $1);
      }
    | error ';' { yyerrok; }
    ;

expr:
      expr '+' expr
      {
          char *t = new_temp();
          emit("+", $1, $3, t);
          $$ = t;
      }
    | expr '-' expr
      {
          char *t = new_temp();
          emit("-", $1, $3, t);
          $$ = t;
      }
    | expr '*' expr
      {
          char *t = new_temp();
          emit("*", $1, $3, t);
          $$ = t;
      }
    | expr '/' expr
      {
          char *t = new_temp();
          emit("/", $1, $3, t);
          $$ = t;
      }
    | '(' expr ')'  { $$ = $2; }
    | ID            { $$ = $1; }
    | NUM           { $$ = $1; }
    ;

%%

void yyerror(const char *s) {
    fprintf(stderr, "Syntax Error: %s\n", s);
}

int main() {
    yyparse();
    return 0;
}
