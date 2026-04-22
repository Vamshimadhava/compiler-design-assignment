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

int scope_lvl = 0;
char current_scope_name[50] = "global";
char current_type[100] = "";
char current_storage[20] = "auto";

int get_size(const char* type) {
    if (strstr(type, "*")) return 8; // Pointer size 8
    int base = 4;
    if (strstr(type, "char")) base = 1;
    else if (strstr(type, "double")) base = 8;
    else if (strstr(type, "short")) base = 2;
    else if (strstr(type, "long")) base = 8;
    else if (strstr(type, "void")) base = 0;
    
    // Arrays
    const char *p = strchr(type, '[');
    if (p) {
        int sz = atoi(p + 1);
        if (sz > 0) return base * sz;
    }
    return base;
}

%}

%union {
    char *str;
}

%token <str> TYPE STORAGE AGGREGATE ID NUM STR_LIT TYPEDEF KEYWORD_PAREN KEYWORD_SIMPLE OP
%type <str> type_spec init_val declarator pointer direct_declarator param_list param array_dims

%left OP
%left '+' '-' '*' '/' '%'
%left '<' '>' '!' '&' '|' '^' '~' '='

%%
program:
      program external_decl
    | /* empty */
    ;

external_decl:
      declaration
    | function_def
    | error ';' { yyerrok; }
    | error '}' { yyerrok; }
    ;

function_def:
      type_spec declarator
      {
          int size = 0;
          char clean_name[100];
          strcpy(clean_name, $2);
          char *p = strchr(clean_name, '('); if (p) *p = 0;
          
          insert_symbol(clean_name, "function", $1, current_storage, size, scope_lvl, yylineno, yycol, NULL);
          scope_lvl++;
      }
      compound_statement
      {
          scope_lvl--;
      }
    ;

declaration:
      type_spec init_declarator_list ';'
      {
          strcpy(current_storage, "auto");
          strcpy(current_type, "");
      }
    | AGGREGATE ID '{' struct_decl_list '}' ';'
      {
          char kind[20];
          sprintf(kind, "%s-tag", $1);
          insert_symbol($2, kind, "composite", "auto", 0, scope_lvl, yylineno, yycol, NULL);
      }
    | TYPEDEF type_spec ID ';'
      {
          insert_symbol($3, "typedef", $2, "none", 0, scope_lvl, yylineno, yycol, NULL);
      }
    | TYPEDEF AGGREGATE ID '{' struct_decl_list '}' ID ';'
      {
          char kind[20];
          sprintf(kind, "%s-tag", $2);
          insert_symbol($3, kind, "composite", "auto", 0, scope_lvl, yylineno, yycol, NULL);
          insert_symbol($7, "typedef", $3, "none", 0, scope_lvl, yylineno, yycol, NULL);
      }
    ;

type_spec:
      TYPE { strcpy(current_type, $1); $$ = strdup($1); strcpy(current_storage, "auto"); }
    | STORAGE TYPE { strcpy(current_storage, $1); strcpy(current_type, $2); $$ = strdup($2); }
    | TYPE STORAGE { strcpy(current_storage, $2); strcpy(current_type, $1); $$ = strdup($1); }
    ;

init_declarator_list:
      init_declarator
    | init_declarator_list ',' init_declarator
    ;

init_declarator:
      declarator
      {
          char combined_type[100];
          sprintf(combined_type, "%s%s", current_type, strstr($1, "[") ? strchr($1, '[') : (strstr($1, "*") ? "*" : ""));
          
          char clean_name[100];
          strcpy(clean_name, $1);
          char *p = strchr(clean_name, '['); if (p) *p = 0;
          while(clean_name[0] == '*') memmove(clean_name, clean_name+1, strlen(clean_name));

          int size = get_size(combined_type);
          insert_symbol(clean_name, "variable", combined_type, current_storage, size, scope_lvl, yylineno, yycol, NULL);
      }
    | declarator '=' init_val
      {
          char combined_type[100];
          sprintf(combined_type, "%s%s", current_type, strstr($1, "[") ? strchr($1, '[') : (strstr($1, "*") ? "*" : ""));
          
          char clean_name[100];
          strcpy(clean_name, $1);
          char *p = strchr(clean_name, '['); if (p) *p = 0;
          while(clean_name[0] == '*') memmove(clean_name, clean_name+1, strlen(clean_name));

          int size = get_size(combined_type);
          insert_symbol(clean_name, "variable", combined_type, current_storage, size, scope_lvl, yylineno, yycol, $3);
      }
    ;

declarator:
      pointer direct_declarator
      {
          char buf[100];
          sprintf(buf, "*%s", $2);
          $$ = strdup(buf);
      }
    | direct_declarator
      {
          $$ = strdup($1);
      }
    ;

pointer:
      '*' { $$ = strdup("*"); }
    | '*' pointer { $$ = strdup("**"); }
    ;

direct_declarator:
      ID { $$ = strdup($1); }
    | ID array_dims
      {
          char buf[100];
          sprintf(buf, "%s%s", $1, $2);
          $$ = strdup(buf);
      }
    | ID '(' param_list ')'
      {
          char buf[100];
          sprintf(buf, "%s()", $1);
          $$ = strdup(buf);
      }
    | ID '(' ')'
      {
          char buf[100];
          sprintf(buf, "%s()", $1);
          $$ = strdup(buf);
      }
    ;

array_dims:
      '[' NUM ']' { char buf[20]; sprintf(buf, "[%s]", $2); $$ = strdup(buf); }
    | '[' ']' { $$ = strdup("[]"); }
    ;

param_list:
      param
      { $$ = strdup($1); }
    | param_list ',' param
      { $$ = strdup($1); }
    ;

param:
      type_spec declarator
      {
          char combined_type[100];
          sprintf(combined_type, "%s%s", current_type, strstr($2, "[") ? strchr($2, '[') : (strstr($2, "*") ? "*" : ""));
          
          char clean_name[100];
          strcpy(clean_name, $2);
          char *p = strchr(clean_name, '['); if (p) *p = 0;
          while(clean_name[0] == '*') memmove(clean_name, clean_name+1, strlen(clean_name));

          insert_symbol(clean_name, "parameter", combined_type, "auto", get_size(combined_type), scope_lvl, yylineno, yycol, NULL);
          $$ = strdup(clean_name);
      }
    | type_spec
      {
          $$ = strdup("");
      }
    ;

struct_decl_list:
      struct_decl_list struct_decl
    | struct_decl
    ;

struct_decl:
      type_spec init_declarator_list ';' 
    ;

init_val:
      NUM { $$ = strdup($1); }
    | STR_LIT { $$ = strdup($1); }
    | '-' NUM { char buf[50]; sprintf(buf, "-%s", $2); $$ = strdup(buf); }
    | ID { $$ = strdup($1); }
    | '{' expr_list '}' { $$ = strdup("{...}"); }
    ;

compound_statement:
      '{' 
      {
          // if we didn't just open a function, we must increment
          // But our grammar makes compound_statement part of function_def where increment is done before '{'.
          // Wait, for blocks inside function:
          // We can do it broadly, but it's okay to skip incrementing for general '{' because function_def already handles it correctly.
      }
      statement_list 
      '}'
    ;

statement_list:
      statement_list statement
    | /* empty */
    ;

statement:
      compound_block
    | declaration
    | expression_stmt
    | KEYWORD_PAREN '(' expression ')' statement
    | KEYWORD_SIMPLE statement
    ;
    
compound_block:
      '{'
      {
          scope_lvl++;
      }
      statement_list
      '}'
      {
          scope_lvl--;
      }
    ;

expression_stmt:
      expression ';'
    | ';'
    ;

expression:
      ID '=' expression
    | ID OP expression
    | expression '+' expression
    | expression '-' expression
    | expression '*' expression
    | expression '/' expression
    | expression '%' expression
    | expression '<' expression
    | expression '>' expression
    | ID
    | NUM
    | STR_LIT
    | ID '(' ')'
    | ID '(' expr_list ')'
    | '&' ID
    | '(' expression ')'
    ;

expr_list:
      expression
    | expr_list ',' expression
    ;

%%

void yyerror(const char *s) {
    // Suppress syntax error printing to console to keep output clean 
    // printf("Syntax Error: %s at line %d\n", s, yylineno);
}

int main() {
    init_symtab();
    yyparse();
    display_symtab();
    return 0;
}
