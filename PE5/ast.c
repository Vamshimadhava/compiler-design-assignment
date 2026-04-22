#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include "ast.h"

ASTNode* create_op_node(char op, ASTNode* left, ASTNode* right) {
    ASTNode* node = (ASTNode*)malloc(sizeof(ASTNode));
    node->type = NODE_OP;
    node->data.op = op;
    node->left = left;
    node->right = right;
    return node;
}

ASTNode* create_num_node(int num) {
    ASTNode* node = (ASTNode*)malloc(sizeof(ASTNode));
    node->type = NODE_NUM;
    node->data.num = num;
    node->left = NULL;
    node->right = NULL;
    return node;
}

ASTNode* create_id_node(char* id) {
    ASTNode* node = (ASTNode*)malloc(sizeof(ASTNode));
    node->type = NODE_ID;
    node->data.id = strdup(id);
    node->left = NULL;
    node->right = NULL;
    return node;
}

void print_postorder(ASTNode* node) {
    if (node == NULL) return;
    
    // Traverse Left Branch (Postorder)
    print_postorder(node->left);
    
    // Traverse Right Branch (Postorder)
    print_postorder(node->right);
    
    // Process Root/Current Node
    if (node->type == NODE_OP) {
        printf("%c ", node->data.op);
    } else if (node->type == NODE_NUM) {
        printf("%d ", node->data.num);
    } else if (node->type == NODE_ID) {
        printf("%s ", node->data.id);
    }
}

void free_ast(ASTNode* node) {
    if (node == NULL) return;
    free_ast(node->left);
    free_ast(node->right);
    if (node->type == NODE_ID) {
        free(node->data.id);
    }
    free(node);
}
