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

void insert_symbol(const char *name, const char *kind, const char *type, const char *storage_class,
                   int size, int scope_num, int line, int col, const char *initializer) {
    if (lookup_symbol(name, scope_num) != NULL) {
        printf("Warning: Symbol '%s' already declared in scope %d\n", name, scope_num);
        return;
    }

    Symbol *new_sym = (Symbol*)malloc(sizeof(Symbol));
    strcpy(new_sym->name, name);
    strcpy(new_sym->kind, kind);
    strcpy(new_sym->type, type);
    strcpy(new_sym->storage_class, storage_class);
    new_sym->size = size;
    new_sym->scope_num = scope_num;
    new_sym->line = line;
    new_sym->col = col;
    if (initializer && strlen(initializer) > 0) {
        strncpy(new_sym->initializer, initializer, 99);
        new_sym->initializer[99] = '\0';
    } else {
        strcpy(new_sym->initializer, "null");
    }

    unsigned int idx = hash(name);
    new_sym->next = hash_table[idx];
    hash_table[idx] = new_sym;
}

Symbol* lookup_symbol(const char *name, int scope_num) {
    unsigned int idx = hash(name);
    Symbol *sym = hash_table[idx];
    while (sym != NULL) {
        if (strcmp(sym->name, name) == 0 && sym->scope_num == scope_num) {
            return sym;
        }
        sym = sym->next;
    }
    return NULL;
}

void display_symtab() {
    FILE *fout = fopen("symbol_table.txt", "w");
    
    const char* sep = "+----------------------+----------------+----------------------+---------------+------+----------+-------------+-------------+\n";
    const char* cols = "| Name                 | Kind           | Type                 | Storage Class | Size | Scope #  | Location    | Initializer |\n";
    
    printf("\n%s%s%s", sep, cols, sep);
    if(fout) fprintf(fout, "%s%s%s", sep, cols, sep);

    for (int i = 0; i < HASH_SIZE; i++) {
        Symbol *sym = hash_table[i];
        while (sym != NULL) {
            char location[30];
            sprintf(location, "L:%d C:%d", sym->line, sym->col);
            
            char buffer[500];
            sprintf(buffer, "| %-20s | %-14s | %-20s | %-13s | %-4d | %-8d | %-11s | %-11s |\n",
                    sym->name, sym->kind, sym->type, sym->storage_class, sym->size, sym->scope_num, location, sym->initializer);
            
            printf("%s", buffer);
            if(fout) fprintf(fout, "%s", buffer);
            
            sym = sym->next;
        }
    }
    
    char footer[500] = "+----------------------+----------------+----------------------+---------------+------+----------+-------------+-------------+\n";
    printf("%s", footer);
    if(fout) {
        fprintf(fout, "%s", footer);
        fclose(fout);
    }
}
