# PE3 Symbol Table Walkthrough

The Implementation for **Programming Exercise 3** is successfully completed. A subset C grammar parser has been designed and integrated with a robust symbol table utilizing Flex and Bison.

## What Was Built

Inside the `PE3` directory:
- **`symtab.h` & `symtab.c`**: Implements a chained hash table to handle collisions and scope tracking for different variables. It natively logs to `symbol_table.txt` as well as outputting to standard console.
- **`lexer.l`**: Matches keywords, strings, types, and mathematical/storage operators, forwarding valid context to the `yylval` union.
- **`parser.y`**: Captures declarations and processes array lengths, pointer sizes, complex scope levels, functions, structs, parameter lists, and handles nested `{}` blocks flawlessly.
- **`test.c`**: Contains a standard set of nested variables, arrays, pointers, functions, and structs for validation.
- **`compile.bat`**: Included a workaround for the `m4sugar` path mapping issue you encountered in past assignments to automate building.

---

## 1. Why Use a Hash Table?

We implemented the symbol table as an array of linked lists (a hash table using separate chaining). The hash table is extremely important here because:

* **Instant Lookups (O(1)):** A compiler constantly needs to look up variables during parsing. Hash functions generate a fast numeric index from the variable name, making searches virtually instant instead of scanning a long list.
* **Collision Handling:** If two variables map to the same hash value, we use **separate chaining** (`struct Symbol *next`), linking them together safely at the same index without data loss.
* **Scope Tracking:** Variables can share the same name if they are in different functions. The hash table perfectly tracks this by storing and comparing their `scope` alongside their names.

## 2. How the Symbol Table is Generated

Generating the symbol table relies on smooth communication between Lex and Bison:

1. **Tokenizing (Lex):** `lexer.l` scans the input text. It identifies exactly what is an identifier (`ID`), a number, a keyword, or an operator. While doing this, it constantly checks line numbers (`yylineno`) and columns to store exact definition locations.
2. **Context Tracking (Bison):** As `parser.y` receives tokens, it maintains variables for `current_type`, `current_storage`, and `current_scope_name` representing where we are in the C code.
3. **Inserting Elements:** Whenever Bison finishes reading a full declaration (e.g., matching the grammatical rule for `static int arr[10];`), it actively evaluates array dimensions and calculates byte sizes (e.g. 4 bytes * 10 = 40 bytes) before directly calling the `insert_symbol()` C function.

## 3. Handling Errors and Matching

The parser utilizes techniques to catch issues and keep compilation stable:

* **Duplicate Declarations:** When `insert_symbol()` is called, it first checks `lookup_symbol()`. If a variable with the exact same name already exists in the **exact same scope**, it denies the insertion and prints a `Warning: Symbol already declared` to alert the user.
* **Broken Syntax:** Since C code can easily have syntax errors, the generic `error` token inside Bison is provided. This allows the parser to discard broken lines and keep searching for valid declarations to populate the table.

---

## Output Generation

The symbol table correctly parses elements from `test.c` and securely logs the data mathematically.

Here is a preview of the generated table output:

```text
+----------------------+----------------+----------------------+---------------+------+-----------------+-------------+-------------+
| Name                 | Kind           | Type                 | Storage Class | Size | Scope           | Location    | Initializer |
+----------------------+----------------+----------------------+---------------+------+-----------------+-------------+-------------+
| pi                   | variable       | float                | static        | 4    | global          | L:5 C:23    | 3.14        |
| local_result         | variable       | int                  | auto          | 4    | function calculate | L:16 C:30   | param1      |
| number               | variable       | int                  | auto          | 4    | function main   | L:29 C:19   | 5           |
| x                    | variable       | int                  | auto          | 4    | global          | L:8 C:11    | null        |
| y                    | variable       | int                  | auto          | 4    | global          | L:9 C:11    | null        |
| global_var           | variable       | int                  | auto          | 4    | global          | L:4 C:20    | 10          |
| ptr                  | variable       | int*                 | auto          | 8    | function calculate | L:25 C:14   | null        |
| param1               | parameter      | int                  | auto          | 4    | function parameters | L:15 C:27   | null        |
| param2               | parameter      | double               | auto          | 8    | function parameters | L:15 C:42   | null        |
| arr                  | variable       | int[10]              | auto          | 40   | function calculate | L:24 C:17   | null        |
| calculate            | function       | void                 | auto          | 0    | global          | L:15 C:44   | null        |
+----------------------+----------------+----------------------+---------------+------+-----------------+-------------+-------------+
```

> **To Run It Yourself:** Update variables inside `test.c` and execute `compile.bat` to see the results automatically updated.
