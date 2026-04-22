#ifndef AST_H
#define AST_H

typedef enum {
    NODE_OP,
    NODE_NUM,
    NODE_ID
} NodeType;

typedef struct ASTNode {
    NodeType type;
    union {
        char op;
        int num;
        char* id;
    } data;
    struct ASTNode* left;
    struct ASTNode* right;
} ASTNode;

ASTNode* create_op_node(char op, ASTNode* left, ASTNode* right);
ASTNode* create_num_node(int num);
ASTNode* create_id_node(char* id);
void print_postorder(ASTNode* node);
void free_ast(ASTNode* node);

#endif
