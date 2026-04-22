#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include "ast.h"

ASTNode* create_op_node(char op, ASTNode *left, ASTNode *right) {
    ASTNode *n = malloc(sizeof(ASTNode));
    n->type = NODE_OP;
    n->data.op = op;
    n->left = left; n->right = right; n->extra = NULL;
    return n;
}

ASTNode* create_num_node(int num) {
    ASTNode *n = malloc(sizeof(ASTNode));
    n->type = NODE_NUM;
    n->data.num = num;
    n->left = n->right = n->extra = NULL;
    return n;
}

ASTNode* create_id_node(char *id) {
    ASTNode *n = malloc(sizeof(ASTNode));
    n->type = NODE_ID;
    n->data.id = strdup(id);
    n->left = n->right = n->extra = NULL;
    return n;
}

ASTNode* create_cond_node(char *rel, ASTNode *left, ASTNode *right) {
    ASTNode *n = malloc(sizeof(ASTNode));
    n->type = NODE_COND;
    strncpy(n->data.rel, rel, 3);
    n->left = left; n->right = right; n->extra = NULL;
    return n;
}

ASTNode* create_if_node(ASTNode *cond, ASTNode *then_s, ASTNode *else_s) {
    ASTNode *n = malloc(sizeof(ASTNode));
    n->type = NODE_IF;
    n->data.op = 0;
    n->left = cond; n->right = then_s; n->extra = else_s;
    return n;
}

ASTNode* create_dowhile_node(ASTNode *body, ASTNode *cond) {
    ASTNode *n = malloc(sizeof(ASTNode));
    n->type = NODE_DOWHILE;
    n->data.op = 0;
    n->left = body; n->right = cond; n->extra = NULL;
    return n;
}

ASTNode* create_seq_node(ASTNode *first, ASTNode *second) {
    if (second == NULL) return first;
    ASTNode *n = malloc(sizeof(ASTNode));
    n->type = NODE_SEQ;
    n->data.op = 0;
    n->left = first; n->right = second; n->extra = NULL;
    return n;
}

static void indent(int depth) {
    for (int i = 0; i < depth; i++) printf("  ");
}

void print_ast(ASTNode *node, int depth) {
    if (!node) return;
    indent(depth);
    switch (node->type) {
        case NODE_OP:
            printf("OP(%c)\n", node->data.op);
            print_ast(node->left,  depth + 1);
            print_ast(node->right, depth + 1);
            break;
        case NODE_NUM:
            printf("NUM(%d)\n", node->data.num);
            break;
        case NODE_ID:
            printf("ID(%s)\n", node->data.id);
            break;
        case NODE_COND:
            printf("COND(%s)\n", node->data.rel);
            print_ast(node->left,  depth + 1);
            print_ast(node->right, depth + 1);
            break;
        case NODE_IF:
            printf("IF\n");
            indent(depth + 1); printf("[COND]\n");
            print_ast(node->left,  depth + 2);
            indent(depth + 1); printf("[THEN]\n");
            print_ast(node->right, depth + 2);
            indent(depth + 1); printf("[ELSE]\n");
            print_ast(node->extra, depth + 2);
            break;
        case NODE_DOWHILE:
            printf("DO-WHILE\n");
            indent(depth + 1); printf("[BODY]\n");
            print_ast(node->left,  depth + 2);
            indent(depth + 1); printf("[COND]\n");
            print_ast(node->right, depth + 2);
            break;
        case NODE_SEQ:
            print_ast(node->left,  depth);
            print_ast(node->right, depth);
            break;
    }
}

void free_ast(ASTNode *node) {
    if (!node) return;
    free_ast(node->left);
    free_ast(node->right);
    free_ast(node->extra);
    if (node->type == NODE_ID) free(node->data.id);
    free(node);
}
