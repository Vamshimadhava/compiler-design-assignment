# PE5 AST & Postorder Traversal Walkthrough

Programming Exercise 5 (PE5) shifts focus away from computing variable math, explicitly exploring **Abstract Syntax Trees (AST)** and **Tree Traversals**. We successfully transformed raw arithmetic equations into structured logic trees in memory and subsequently printed them out via a bottom-up parsing methodology.

## What Was Built

Inside the `PE5` directory:
- **`ast.h` & `ast.c`**: We defined an explicit memory architecture containing an `ASTNode` struct. It maps roots (`NODE_OP` operators like `+`) and child branches (`NODE_NUM`/`NODE_ID` operands) together cleanly. The `print_postorder()` function uses recursive algorithms to actively print the *left branch*, then the *right branch*, and finally the *root/operator head*.
- **`lexer.l`**: Matches simple math IDs (`a`), raw numbers (`5`), operators, namespaces, and discards whitespaces, forwarding the recognized symbols upwards.
- **`parser.y`**: Structurally linking operations to the AST. Instead of performing calculating like `5+5=10`, the `%left` BODMAS structure actively calls `create_op_node()` linking numbers/variables together and pushing the root dynamically upward until the expression fully parses.
- **`test.txt`**: Tests strict math expressions handling standard structures and operator-precedence parentheses combinations like `(a + b) * c`.
- **`compile.bat`**: Retained the `m4sugar` map tracking to flawlessly compile and pipe the C engine towards execution automatically parsing `test.txt`.

---

## 1. How the Tree Links Top-to-Bottom

Let's quickly analyze how `(a + b) * c` generates the AST:

1. **Tokenization (Lex):** `lexer.l` sends `(`, `a`, `+`, `b`, `)`, `*`, and `c` natively to the parser as streams of isolated blocks.
2. **Prioritization (Bison):** Because the grammar explicitly respects `( )`, Bison groups `a + b` first.
3. **Node Generation (`ast.c`):** Bison runs `create_op_node('+', a, b)`. Imagine this creates a tree root named `+` pointing left to `a` and right to `b`.
4. **Final Assembly:** As Bison processes the `*`, it executes `create_op_node('*', previous_tree, c)`. The root of the entire AST is now `*`. Its left child points to the entire `a+b` sub-tree, and the right child points directly to `c`.

## 2. Generating Reverse Polish Notation (RPN)

Generating RPN mathematically requires a **Postorder Tree Traversal** approach. Our dedicated `print_postorder(ASTNode* node)` algorithm achieves this elegantly:

* **The Rule:** Process the Left Child -> Process the Right Child -> Process the Root Node.
* Using our `(a + b) * c` tree example from earlier, the algorithm starts at the main root (`*`). 
* It dives down the left side into the `+` sub-tree. 
* Inside `+`, it dives further left and hits the generic leaf variable `a`. **It prints `a`.** 
* Then it hits the right generic leaf variable `b`. **It prints `b`.** 
* The `+` children are exhausted, so it moves back up and prints the `+` head.
* The main root (`*`) left side is now completely exhausted, so it dives to the right side and hits leaf `c`. **It prints `c`.**
* The main root's children are completely exhausted, so at the absolute latest stage, it prints the root `*`.
* **Output:** `a b + c *` automatically emerges!

---

## Output Demonstration

When running `test.txt` with standard expressions, the tree systematically restructures algorithms exactly matching logic constraints and Postorder parameters correctly converting to RPN output mathematically.

```text
Evaluating Custom Test Expressions...
AST Postorder (RPN): a b c * + 
AST Postorder (RPN): a b + c * 
AST Postorder (RPN): 5 3 * 2 - 
AST Postorder (RPN): x y / z w * + 
```

> **To Run It Yourself:** Just type any math string into `test.txt`, run `compile.bat`, and review the `output.txt` results!
