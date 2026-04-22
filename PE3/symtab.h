#ifndef SYMTAB_H
#define SYMTAB_H

#define HASH_SIZE 211

typedef struct Symbol {
    char name[100];
    char kind[50];            // variable/function/parameter/typedef/enum-const/struct-tag/union-tag
    char type[100];           // base + pointer/array info
    char storage_class[20];   // auto, static, extern, register
    int size;                 // size in bytes
    int scope_num;            // scope number: 0 for global, 1+ for nested
    int line;
    int col;
    char initializer[100];    // string representing initializer
    struct Symbol *next;
} Symbol;

void init_symtab();
void insert_symbol(const char *name, const char *kind, const char *type, const char *storage_class,
                   int size, int scope_num, int line, int col, const char *initializer);
Symbol* lookup_symbol(const char *name, int scope_num);
void display_symtab();

#endif
