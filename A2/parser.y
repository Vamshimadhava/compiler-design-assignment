%{
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include "ast.h"

int yylex();
void yyerror(const char *s);

/* ── ICG helpers ── */
int label_count = 0;
int temp_count  = 0;

char* new_label() {
    char *l = malloc(16);
    sprintf(l, "L%d", label_count++);
    return l;
}

char* new_temp() {
    char *t = malloc(16);
    sprintf(t, "t%d", temp_count++);
    return t;
}

void emit(const char *op, const char *a1, const char *a2, const char *res) {
    printf("(%s, %s, %s, %s)\n", op, a1, a2 ? a2 : "null", res);
}

void emit_label(const char *lbl) {
    printf("%s:\n", lbl);
}

/* ── ICG: walk AST and generate 3-address code ── */
char* gen(ASTNode *node);

char* gen(ASTNode *node) {
    if (!node) return "null";

    switch (node->type) {

        case NODE_ID:  return node->data.id;
        case NODE_NUM: { char *s = malloc(16); sprintf(s, "%d", node->data.num); return s; }

        case NODE_OP: {
            if (node->data.op == '=') {
                char *src  = gen(node->right);
                char *dest = node->left->data.id;
                emit("=", src, NULL, dest);
                return dest;
            }
            char *l = gen(node->left);
            char *r = gen(node->right);
            char *t = new_temp();
            char op[2] = { node->data.op, '\0' };
            emit(op, l, r, t);
            return t;
        }

        case NODE_COND: {
            return NULL;
        }

        case NODE_IF: {
            ASTNode *cond  = node->left;
            char *lbl_else = new_label();
            char *lbl_end  = new_label();

            char *l = gen(cond->left);
            char *r = gen(cond->right);

            char ifop[16];
            sprintf(ifop, "ifFalse_%s", cond->data.rel);

            emit(ifop, l, r, lbl_else);

            gen(node->right);

            printf("(goto, -, -, %s)\n", lbl_end);
            emit_label(lbl_else);

            gen(node->extra);

            emit_label(lbl_end);
            return "-";
        }

        case NODE_DOWHILE: {
            char *lbl_start = new_label();
            emit_label(lbl_start);

            gen(node->left);

            ASTNode *cond = node->right;
            char *l = gen(cond->left);
            char *r = gen(cond->right);

            char ifop[16];
            sprintf(ifop, "if_%s", cond->data.rel);
            emit(ifop, l, r, lbl_start);
            return "-";
        }

        case NODE_SEQ: {
            gen(node->left);
            gen(node->right);
            return "-";
        }
    }
    return "-";
}
%}

%union {
    char       *str;
    struct ASTNode *node;
}

%token <str>  ID NUM RELOP
%token        DO WHILE IF ELSE

%type  <node> program S C expr

%right '='
%left  '+' '-'
%left  '*' '/'

%%

program:
      S
      {
          printf("\n=== AST ===\n");
          print_ast($1, 0);
          printf("\n=== ICG (3-Address Code) ===\n");
          gen($1);
          free_ast($1);
      }
    ;

S:
      DO '{' S '}' WHILE '(' C ')' ';' S
      { $$ = create_seq_node(create_dowhile_node($3, $7), $10); }

    | IF '(' C ')' '{' S '}' ELSE '{' S '}' S
      { $$ = create_seq_node(create_if_node($3, $6, $10), $12); }

    | ID '=' expr ';' S
      {
          ASTNode *assign = create_op_node('=', create_id_node($1), $3);
          $$ = create_seq_node(assign, $5);
      }


    | /* empty */ { $$ = NULL; }
    ;

C:
      ID RELOP ID
      { $$ = create_cond_node($2, create_id_node($1), create_id_node($3)); }
    ;

expr:
      expr '+' expr { $$ = create_op_node('+', $1, $3); }
    | expr '-' expr { $$ = create_op_node('-', $1, $3); }
    | expr '*' expr { $$ = create_op_node('*', $1, $3); }
    | expr '/' expr { $$ = create_op_node('/', $1, $3); }
    | '(' expr ')'  { $$ = $2; }
    | ID            { $$ = create_id_node($1); }
    | NUM           { $$ = create_num_node(atoi($1)); }
    ;

%%

void yyerror(const char *s) {
    fprintf(stderr, "Syntax Error: %s\n", s);
}

int main() {
    yyparse();
    return 0;
}
