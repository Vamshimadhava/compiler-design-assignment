# Compiler Design Assignment - Professor Presentation

## Summary of Completed Tasks

### ✅ Task 1: Scope Numbers in PE3

**Modification:** Changed from scope *strings* to scope *numbers*

**Files Modified:**
- `PE3/symtab.h` → Added `int scope_num` field
- `PE3/symtab.c` → Updated display and lookup to use scope numbers  
- `PE3/parser.y` → Pass `scope_lvl` instead of scope strings

**Scope Number Mapping:**
```
Scope 0 = Global scope
Scope 1 = First level function/block
Scope 2 = Nested block within function
Scope 3+ = Deeper nesting levels
```

**Verified Output:**
```
| Name        | Kind       | Type  | Storage | Size | Scope # | Location   | Initializer |
|─────────────|────────────|───────|─────────|──────|─────────|────────────|─────────────|
| global_var  | variable   | int   | auto    | 4    | 0       | L:4 C:21   | 100         |
| pi          | variable   | float | static  | 4    | 0       | L:5 C:23   | 3.14        |
| main        | function   | void  | auto    | 0    | 0       | L:12 C:14  | null        |
| x           | variable   | int   | auto    | 4    | 1       | L:13 C:14  | 5           |
| y           | variable   | int   | auto    | 4    | 1       | L:14 C:11  | null        |
| z           | variable   | char  | auto    | 1    | 2       | L:17 C:19  | 1           |
```

**Build Status:** ✅ Compiles successfully

---

### ✅ Task 2: Division by Zero Error Detection in PE4

**Status:** ✅ Already Implemented

**Location:** `PE4/parser.y` lines 60-71

**Code:**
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

**Features:**
- ✅ Checks if divisor is zero before performing division
- ✅ Prints error with line number
- ✅ Returns 0 as safe default value
- ✅ Continues execution (graceful error handling)

**Test Case:**
```c
// File: PE4/test_div_by_zero.c
int a, b;
float result;

a = 100;
b = 0;
result = a / b;  // Will trigger: "Error Line 6: Division by zero."
```

**Additional PE4 Features:**
- ✅ Undeclared variable detection: "Error Line X: Variable 'z' not declared."
- ✅ Type mismatch detection: "Error Line X: Type mismatch - assigning float to int variable 'a'."

**Build Status:** ✅ Compiles successfully

---

### ✅ Task 3: Postorder Traversal (RPN) in PE5

**What is Postorder Traversal?**

Visits tree nodes in order: **Left → Right → Root**

**Mathematical Example:** Expression `a + b * c`

**Parse Tree:**
```
        +
       / \
      a   *
         / \
        b   c
```

**Postorder Steps:**
```
Step 1: Visit left subtree   → 'a'    (output: a)
Step 2: Visit right subtree  
        Step 2a: left of *   → 'b'    (output: b)
        Step 2b: right of *  → 'c'    (output: c)
        Step 2c: * itself            (output: *)
Step 3: Visit root '+'                 (output: +)

RESULT: "a b c * +" (Reverse Polish Notation)
```

**Why Postorder?**
- **Stack-based evaluation:** Push operands, pop when operator found
- **No parentheses needed:** Order inherently correct
- **Compiler-friendly:** Natural for code generation
- **Evaluation:** `a b c * +` means: multiply b and c first, then add a

**Verified PE5 Output:**
```
Evaluating Custom Test Expressions...
AST Postorder (RPN): a b c * +         (a + b*c: multiply first, then add)
AST Postorder (RPN): a b + c *         ((a+b)*c: add first, then multiply)
AST Postorder (RPN): 5 3 * 2 -         (5*3-2: multiply first, then subtract)
AST Postorder (RPN): x y / z w * +     (x/y + z*w: divisions/multiply first, then add)
```

**Build Status:** ✅ Compiles successfully

---

## Quick Verification Commands

```bash
# Build all assignments
bash build_all.sh

# Or build specific assignments
cd PE3 && bash build.sh   # View scope numbers (0, 1, 2...)
cd PE4 && bash build.sh   # See semantic error detection
cd PE5 && bash build.sh   # View RPN postorder output
```

---

## Implementation Details

### PE3 Changes - Scope Number Tracking
**Before:**
```c
char scope[50];  // Stored as string: "global", "function main", "block 1"
insert_symbol(..., "global", ...);
```

**After:**
```c
int scope_num;   // Stored as number: 0, 1, 2, 3...
insert_symbol(..., 0, ...);  // 0 for global
```

### PE4 Error Handling Hierarchy
1. **Lexical errors** → Invalid tokens (handled by lexer)
2. **Syntax errors** → Invalid grammar (handled by parser)
3. **Semantic errors** → Type mismatches, undeclared variables (handled by parser actions)
4. **Runtime errors** → Division by zero (checked during expression evaluation)

### PE5 AST Traversal Algorithm
```
void print_postorder(ASTNode* node) {
    if (!node) return;
    
    print_postorder(node->left);      // Left subtree
    print_postorder(node->right);     // Right subtree
    printf("%c ", node->data.op);     // Current node
}
```

---

## Compiler Pipeline Phases Demonstrated

| Phase | Assignment | Status |
|-------|-----------|--------|
| **Lexical Analysis** | PE1 | ✅ Token recognition |
| **Syntax Analysis** | A1, PE2 | ✅ Grammar parsing |
| **Semantic Analysis** | PE3, PE4 | ✅ Scope checking, type checking |
| **AST Generation** | A2, PE5 | ✅ Tree construction |
| **Intermediate Code** | A2, PE6 | ✅ 3-address code |
| **Error Detection** | PE4 | ✅ Runtime error checking |

---

## Summary

All three tasks have been successfully implemented and verified:

✅ **PE3** - Scope numbers track nesting levels (0=global, 1+=nested)
✅ **PE4** - Division by zero detection catches runtime errors
✅ **PE5** - Postorder traversal generates RPN for efficient evaluation

All code compiles cleanly and produces correct output! 🎓
