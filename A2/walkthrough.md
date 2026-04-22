# Verification Walkthrough - Control Flow Implementation

I have completed the verification of the `if-else` and `do-while` extensions in the `A2` compiler. The implementation is confirmed to be robust and correctly follows the specified grammar productions and ICG logic.

## 1. Verified Grammar Productions

The grammar in [parser.y](file:///d:/sem%206/CD%20LAB/compiler%20design%20assignment/A2/parser.y) correctly implements:
- `S → do {S} while (C); S`
- `S → if (C) {S} else {S} S`
- `C → ID rel ID` (where `rel` includes all required operators)

## 2. AST Construction Result

Testing with balanced `if-else` and `do-while` blocks yielded a structured AST as shown below:

```text
IF
  [COND]
    COND(<)
      ID(a)
      ID(b)
  [THEN]
    OP(=)
       ...
  [ELSE]
    OP(=)
       ...
DO-WHILE
  [BODY]
    OP(=)
       ...
  [COND]
    COND(<=)
       ...
```

## 3. ICG (3-Address Code) Generation

The 3-address code generation logic was verified for correct label placement and conditional branching:

> [!TIP]
> **if-else** uses `ifFalse_<rel>` to jump to the `else` label if the condition is not met.
> **do-while** uses `if_<rel>` at the end of the body to jump back to the start label.

```text
=== ICG (3-Address Code) ===
(ifFalse_<, a, b, L0)      <-- Jump to Else
(+, a, b, t0)
(=, t0, -, x)
(goto, -, -, L1)           <-- Skip Else
L0:                        <-- Else Label
(-, a, b, t1)
(=, t1, -, x)
L1:                        <-- End If Label
...
L4:                        <-- Start Do Label
(+, i, 1, t2)
(=, t2, -, i)
(if_<=, i, n, L4)          <-- Jump back if condition true
```

# Compiler Project: AST and ICG for Control Flow

This project implements a C-like compiler frontend that performs Lexical Analysis, Syntax Analysis (parsing), Abstract Syntax Tree (AST) construction, and Intermediate Code Generation (ICG) for control flow statements.

## 🚀 Features
- **Assignment Statements**: Supports standard arithmetic operations and variable assignments.
- **Control Flow**: 
    - `if-else` statements with mandatory else blocks.
    - `do-while` loops.
- **AST Construction**: Generates a hierarchical tree representation of the source code.
- **Intermediate Code (ICG)**: Generates 3-address code using temporaries and labels.

## 📋 Grammar Productions
The compiler follows these specific productions for control flow:
- `S → do {S} while (C); S`
- `S → if (C) {S} else {S} S`
- `C → ID rel ID`
- `rel → < | > | <= | >= | == | !=`

## 📁 File Structure
- `lexer.l`: Flex specification for lexical tokens.
- `parser.y`: Bison specification for grammar, AST construction, and ICG logic.
- `ast.h` / `ast.c`: Data structures and functions for managing AST nodes.
- `compile.bat`: Automation script for building and running the compiler.
- `test.c`: Sample input file for verification.

## 🛠️ How to Run
Simply execute the batch script in the `A2` directory:
```bash
compile.bat
