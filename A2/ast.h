#ifndef AST_H
#define AST_H

typedef enum {
    NODE_OP,
    NODE_NUM,
    NODE_ID,
    NODE_COND,
    NODE_IF,
    NODE_DOWHILE,
    NODE_SEQ
} NodeType;

typedef struct ASTNode {
    NodeType type;
    union {
        char  op;
        int   num;
        char *id;
        char  rel[3];
    } data;
    struct ASTNode *left;
    struct ASTNode *right;
    struct ASTNode *extra;
} ASTNode;

ASTNode* create_op_node(char op, ASTNode *left, ASTNode *right);
ASTNode* create_num_node(int num);
ASTNode* create_id_node(char *id);
ASTNode* create_cond_node(char *rel, ASTNode *left, ASTNode *right);
ASTNode* create_if_node(ASTNode *cond, ASTNode *then_s, ASTNode *else_s);
ASTNode* create_dowhile_node(ASTNode *body, ASTNode *cond);
ASTNode* create_seq_node(ASTNode *first, ASTNode *second);

void print_ast(ASTNode *node, int depth);
void free_ast(ASTNode *node);

#endif
