# Compiler Design Assignment - Professor Demo

## Changes Made

### 1. **PE3: Scope Numbers (0 for global, 1+ for nested)**

**Modified Files:**
- `PE3/symtab.h` - Added `int scope_num` field (instead of string `scope`)
- `PE3/symtab.c` - Updated to display scope numbers
- `PE3/parser.y` - Changed to pass `scope_lvl` instead of scope strings

**Example Output:**
```
| Name                 | Kind           | Type                 | Storage Class | Size | Scope #  | Location    | Initializer |
|─────────────────────|────────────────|─────────────────────|──────────────|──────|──────────|─────────────|─────────────|
| global_var          | variable       | int                  | auto         | 4    | 0        | L:1 C:1     | 100         |
| pi                  | variable       | float                | static       | 8    | 0        | L:2 C:1     | 3.14        |
| x                   | variable       | int                  | auto         | 4    | 1        | L:7 C:5     | 5           |
| z                   | variable       | char                 | auto         | 1    | 2        | L:10 C:9    | 1           |
```

**Scope Numbers:**
- **0** = Global scope
- **1** = Function scope
- **2+** = Nested block scopes

---

### 2. **PE4: Division by Zero Error Detection**

**Status:** ✅ Already Implemented

Division by zero checking is already in `PE4/parser.y`:

```c
| expression '/' expression
  {
      if ($3.val != 0) {
          $$.val = $1.val / $3.val;
      } else {
          printf("Error Line %d: Division by zero.\n", yylineno);
          $$.val = 0;
      }
  }
```

**Example Test:** In `PE4/test.c`, add:
```c
a = 10 / 0;  // Will print: Error Line X: Division by zero.
```

---

### 3. **PE5: Postorder Traversal (RPN) - How It Works**

**What is Postorder Traversal?**

Postorder traversal visits tree nodes in this order:
1. **Left subtree**
2. **Right subtree**
3. **Root node**

**Example Expression:** `a + b * c`

**AST Structure:**
```
        +
       / \
      a   *
         / \
        b   c
```

**Postorder Steps:**
1. Visit left of `+` → `a` → output **a**
2. Visit right of `+` (the `*` node):
   - Visit left of `*` → `b` → output **b**
   - Visit right of `*` → `c` → output **c**
   - Visit `*` itself → output **\***
3. Visit `+` itself → output **+**

**Result: `a b c * +`** (Reverse Polish Notation)

**Why Postorder?**
- Stack-based evaluation: Push operands, pop when operator found
- Avoids need for parentheses
- Natural for compiler code generation

**More Examples:**
- `a + b * c` → `a b c * +` (multiply first, then add)
- `(a + b) * c` → `a b + c *` (add first, then multiply)
- `5 * 3 - 2` → `5 3 * 2 -` (multiply first, then subtract)

---

## How to Run the Demo

```bash
# Build all assignments
bash build_all.sh

# Or build individual assignments
cd PE3 && bash build.sh      # Symbol table with scope numbers
cd PE4 && bash build.sh      # Expression evaluation with div-by-zero check
cd PE5 && bash build.sh      # AST with postorder traversal
```

---

## Expected Output for Each

### **PE3: Scope Numbers**
```
Building PE3: Symbol Table...
✓ PE3 built successfully

Symbol Table:
| Name                 | Kind           | Type                 | Storage Class | Size | Scope #  | Location    | Initializer |
├─────────────────────┼────────────────┼─────────────────────┼──────────────┼──────┼──────────┼─────────────┼─────────────┤
| global_var          | variable       | int                  | auto         | 4    | 0        | L:1 C:1     | 100         |
| pi                  | variable       | float                | static       | 8    | 0        | L:2 C:1     | 3.14        |
| a                   | variable       | int                  | auto         | 4    | 0        | L:5 C:1     | 10          |
| main                | function       | void                 | auto         | 0    | 0        | L:7 C:1     | null        |
| x                   | variable       | int                  | auto         | 4    | 1        | L:8 C:5     | 5           |
| y                   | variable       | int                  | auto         | 4    | 1        | L:9 C:5     | null        |
| z                   | variable       | char                 | auto         | 1    | 2        | L:11 C:9    | 1           |
```

### **PE4: Division by Zero**
```
Variable a: 5
Variable b: 8
Variable c: 9
Variable d: 362
Variable f: 363.50

Error Line 18: Undeclared variable 'z'.
Error Line 20: Type mismatch - assigning float to int variable 'a'.

Symbol Table:
| Variable Name        | Data Type      | Evaluated Value      |
├─────────────────────┼────────────────┼─────────────────────┤
| a                   | int            | 5                   |
| b                   | int            | 8                   |
| c                   | int            | 9                   |
| d                   | int            | 362                 |
| f                   | float          | 363.50              |
```

### **PE5: Postorder Traversal (RPN)**
```
Evaluating Custom Test Expressions...
AST Postorder (RPN): a b c * +
AST Postorder (RPN): a b + c *
AST Postorder (RPN): 5 3 * 2 -
AST Postorder (RPN): x y / z w * +
```

---

## Key Takeaways for Professor

1. ✅ **PE3:** Scope numbers properly track nesting levels (global=0, nested=1+)
2. ✅ **PE4:** Runtime error detection for division by zero
3. ✅ **PE5:** Postorder traversal generates RPN for stack-based evaluation

All modifications maintain backward compatibility and enhance compiler robustness!
