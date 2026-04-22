# PE4 Expression Evaluation Walkthrough

The Implementation for **Programming Exercise 4 (PE4)** is entirely complete! We have transitioned from simply scraping metadata (like PE3) into actively calculating arithmetic and verifying logical constraints directly through Lex and Bison.

## 1. How the Files Connect 

Our Lex/YACC compiler structure relies on specific roles feeding data forward securely:

1. **`lexer.l` (The Scanner):** Reads the code character-by-character. It matches words/numbers against regex (like `DIGIT`). If it sees `5`, it uses `.ival = atoi(yytext)` to convert the string `"5"` into the actual integer `5` and returns `INT_NUM`.
2. **`parser.y` (The Evaluator):** It receives tokens like `INT_NUM` and `ID`. Through its grammar rules, when it reads `a + b * c`, because of the `%left` BODMAS declarations at the top of the file, it evaluates `b * c` first, saving the temporary float/int value, and sequentially adds `a`. Finally, upon an assignment token (`=`), it triggers the symbol table.
3. **`symtab.c` (The Database):** It holds the hash table for every variable. When the parser says "Update `d` with the value `77`", `symtab.c` searches the list, finds `d`, ensures its recorded data-types match the evaluated `77`, and saves it.

## 2. Dynamic Error Handling: How it works

As requested, the compiler meticulously checks for programmatic errors:

### A. "Variable Not Declared" Error
* **How it works:** When you create a line like `z = 100;`, the parser evaluates `100` and attempts to push it to `z`. In `symtab.c`, `update_symbol_value()` checks if `z` exists in our hash table. If the lookup returns `NULL`, it actively blocks the variable creation and triggers a failure message.
* **Console Output:** 
  > `Error Line 12: Variable 'z' not declared.`

### B. "Type Mismatch" Error
* **How it works:** When you declare `int a;` and then try to execute `a = 5.5;`, the parser evaluates `5.5` successfully as a float. It then tells `symtab.c` to update `a`. However, `symtab.c` pulls the original `is_declared` metadata of `a` and sees its `type` is locked as `"int"`. Recognizing the incompatibility between `"float"` and `"int"`, it explicitly rejects the value and throws a syntax mismatch warning. 
* **Console Output:** 
  > `Error Line 15: Type mismatch in assignment. Cannot assign a 'float' value to 'int' variable 'a'.`

---

## 3. Verified Output

When evaluating your target input (`a=5, b=8, c=9, d=a+b*c`) inside `test.c` (alongside some error test triggers), our compiled engine perfectly handles and evaluates the output exactly as requested (`77`):

```text
Error Line 12: Variable 'z' not declared.
Error Line 15: Type mismatch in assignment. Cannot assign a 'float' value to 'int' variable 'a'.

+----------------------+----------------+----------------------+
| Variable Name        | Data Type      | Evaluated Value      |
+----------------------+----------------+----------------------+
| a                    | int            | 5                    |
| b                    | int            | 8                    |
| c                    | int            | 9                    |
| d                    | int            | 77                   |
| f                    | float          | 78.50                |
+----------------------+----------------+----------------------+
```

Here, `d` accurately reflects `5 + 8 * 9 = 77`, and `f` evaluates appropriately as a float.

> **To Run It Yourself:** Simply run `compile.bat` in your terminal to see the live evaluation process!
