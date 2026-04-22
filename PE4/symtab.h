#ifndef SYMTAB_H
#define SYMTAB_H

#define HASH_SIZE 211

typedef struct Symbol {
    char name[100];
    char type[20];       // "int" or "float"
    double value;        // Store value as double to hold both ints and floats during math
    int is_declared;     // 1 if declared, 0 otherwise
    struct Symbol *next;
} Symbol;

void init_symtab();
void declare_symbol(const char *name, const char *type, int line);
void update_symbol_value(const char *name, double value, const char *expr_type, int line);
Symbol* lookup_symbol(const char *name);
void display_symtab();

#endif
