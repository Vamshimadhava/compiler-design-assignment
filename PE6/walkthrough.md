# PE6 Three-Address Intermediate Code Walkthrough

Programming Exercise 6 generates **Three-Address Intermediate Code (IC)**
in **Quadruple format** from arithmetic expressions and assignments.

## What Was Built

- **`lexer.l`**: Tokenizes identifiers, numbers, and operators.
- **`parser.y`**: Grammar that generates a temporary per binary operation
  and emits a quadruple instruction immediately.
- **`test.c`**: Test file with assignments and expressions.
- **`compile.bat`**: Builds and runs everything.

---

## How It Works

### 1. `new_temp()` — Temporary Generator
Every binary operation needs a storage location. `new_temp()` returns
`t0`, `t1`, `t2`... incrementally, simulating compiler-generated
registers.

### 2. `emit()` — Quadruple Printer
```c
void emit(const char *op, const char *arg1, const char *arg2, const char *result)
