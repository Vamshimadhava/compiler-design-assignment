#include "symtab.h"
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

Symbol *hash_table[HASH_SIZE];

unsigned int hash(const char *str) {
    unsigned int hash = 5381;
    int c;
    while ((c = *str++))
        hash = ((hash << 5) + hash) + c; 
    return hash % HASH_SIZE;
}

void init_symtab() {
    for (int i = 0; i < HASH_SIZE; i++) {
        hash_table[i] = NULL;
    }
}

Symbol* lookup_symbol(const char *name) {
    unsigned int idx = hash(name);
    Symbol *sym = hash_table[idx];
    while (sym != NULL) {
        if (strcmp(sym->name, name) == 0) {
            return sym;
        }
        sym = sym->next;
    }
    return NULL;
}

void declare_symbol(const char *name, const char *type, int line) {
    Symbol *existing = lookup_symbol(name);
    if (existing != NULL) {
        printf("Error Line %d: Variable '%s' is already declared.\n", line, name);
        return;
    }

    Symbol *new_sym = (Symbol*)malloc(sizeof(Symbol));
    strcpy(new_sym->name, name);
    strcpy(new_sym->type, type);
    new_sym->value = 0.0;
    new_sym->is_declared = 1;

    unsigned int idx = hash(name);
    new_sym->next = hash_table[idx];
    hash_table[idx] = new_sym;
}

void update_symbol_value(const char *name, double value, const char *expr_type, int line) {
    Symbol *sym = lookup_symbol(name);
    if (sym == NULL) {
        printf("Error Line %d: Variable '%s' not declared.\n", line, name);
        return;
    }

    // Checking for Type Mismatch
    if (strcmp(sym->type, "int") == 0 && strcmp(expr_type, "float") == 0) {
        printf("Error Line %d: Type mismatch in assignment. Cannot assign a 'float' value to 'int' variable '%s'.\n", line, name);
        // We will purposely skip setting the value to simulate compilation failure locking
        return; 
    } 

    sym->value = value;
}

void display_symtab() {
    FILE *fout = fopen("symbol_table.txt", "w");
    
    char* header = "+----------------------+----------------+----------------------+\n"
                   "| Variable Name        | Data Type      | Evaluated Value      |\n"
                   "+----------------------+----------------+----------------------+\n";
    printf("\n%s", header);
    if(fout) fprintf(fout, "%s", header);

    for (int i = 0; i < HASH_SIZE; i++) {
        Symbol *sym = hash_table[i];
        while (sym != NULL) {
            char buffer[500];
            char val_str[50];
            
            // Format output mathematically matching its defined type
            if (strcmp(sym->type, "int") == 0) {
                sprintf(val_str, "%d", (int)sym->value);
            } else {
                sprintf(val_str, "%.2f", sym->value);
            }

            sprintf(buffer, "| %-20s | %-14s | %-20s |\n", sym->name, sym->type, val_str);
            
            printf("%s", buffer);
            if(fout) fprintf(fout, "%s", buffer);
            
            sym = sym->next;
        }
    }
    
    char* footer = "+----------------------+----------------+----------------------+\n";
    printf("%s", footer);
    if(fout) {
        fprintf(fout, "%s", footer);
        fclose(fout);
    }
}
