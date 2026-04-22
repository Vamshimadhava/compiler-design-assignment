# Compiler Design Assignment - WSL Setup Guide

## 📋 Prerequisites

This project uses **Flex**, **Bison**, and either **Clang** or **GCC** to compile a C-like compiler implementation. All scripts are optimized for **Windows Subsystem for Linux (WSL2)**.

### Install Required Tools in WSL

```bash
# Update package manager
sudo apt update && sudo apt upgrade -y

# Install Flex, Bison, and Clang/GCC
sudo apt install -y flex bison clang gcc build-essential
```

**Verify installation:**
```bash
flex --version
bison --version
clang --version
gcc --version
```

---

## 🚀 Quick Start

### Option 1: Build All Exercises at Once

```bash
cd "c:\Users\vamsh\OneDrive\Desktop\compiler design assignment\compiler design assignment"
bash build_all.sh
```

This will compile all assignments (A1, A2, PE1-PE6) and generate executables in each directory.

### Option 2: Build Individual Exercises

```bash
# Example: Build A1
cd A1
bash build.sh

# Run A1
./parser < test.c
```

**Available directories:**
- `A1/` - Basic Lexer & Parser
- `A2/` - AST & Intermediate Code Generation
- `PE1/` - Comprehensive Lexer with Error Checking
- `PE2/` - Parser with Declarations & Expressions
- `PE3/` - Symbol Table with Hash Table
- `PE4/` - Expression Evaluation with Error Handling
- `PE5/` - AST & Postorder Traversal (RPN)
- `PE6/` - Three-Address Code (Quadruples)

---

## 📖 How to Run Each Exercise

### A1: Basic Lexer & Parser

```bash
cd A1
bash build.sh
./parser < test.c
```

**Expected Output:** Parsing results (or error messages if syntax is invalid)

---

### A2: AST & ICG

```bash
cd A2
bash build.sh
./parser < test.c
```

**Expected Output:** 
- AST (Abstract Syntax Tree) structure
- 3-address intermediate code with labels

---

### PE1: Comprehensive Lexer

```bash
cd PE1
bash build.sh
./lexer test.c
```

**Expected Output:**
```
KEYWORD: int
IDENTIFIER: main
...
LEXICAL_ERROR: unterminated string
TOTAL_TOKENS: 25
```

---

### PE2: Parser with Declarations & Expressions

```bash
cd PE2
bash build.sh
./parser < test.c
```

**Expected Output:** Parse tree or syntax validation

---

### PE3: Symbol Table

```bash
cd PE3
bash build.sh
./parser < test.c
```

**Expected Output:**
- Console symbol table display
- `symbol_table.txt` generated with formatted table

---

### PE4: Expression Evaluation

```bash
cd PE4
bash build.sh
./parser < test.c
```

**Expected Output:**
```
+-----+--------+-------+
|Name | Type   | Value |
+-----+--------+-------+
| a   | int    | 5     |
| b   | int    | 8     |
| d   | int    | 77    |
+-----+--------+-------+
```

---

### PE5: AST & Postorder Traversal

```bash
cd PE5
bash build.sh
./parser < test.txt
```

**Expected Output:**
```
AST Postorder (RPN): a b + c *
AST Postorder (RPN): 5 3 * 2 -
```

---

### PE6: Three-Address Code

```bash
cd PE6
bash build.sh
./parser < test.c
```

**Expected Output:**
```
(*, b, a, t0)
(+, a, t0, t1)
(=, t1, -, c)
```

---

## 🔧 Compiler Selection

All `build.sh` scripts automatically:
1. **Check for Clang first** (preferred LLVM compiler)
2. **Fall back to GCC** if Clang is not available
3. Report which compiler is being used

### Force GCC if needed:

Edit the relevant `build.sh` and change:
```bash
CC="gcc"
```

### Force Clang:

Edit the relevant `build.sh` and change:
```bash
CC="clang"
```

---

## 📂 File Structure

```
compiler design assignment/
├── build_all.sh           # Master build script
├── misc.txt               # Quick reference
├── A1/
│   ├── build.sh           # WSL build script
│   ├── lexer.l            # Flex specification
│   ├── parser.y           # Bison grammar
│   ├── test.c             # Test input
│   └── parser             # Generated executable
├── A2/
│   ├── build.sh
│   ├── lexer.l
│   ├── parser.y
│   ├── ast.h / ast.c      # AST implementation
│   ├── test.c
│   └── parser
├── PE1/ through PE6/      # Similar structure
```

---

## 🐛 Troubleshooting

### Error: "Command not found: flex / bison / gcc / clang"

**Solution:** Install missing tools:
```bash
sudo apt install -y flex bison clang gcc
```

### Error: "Permission denied" when running build.sh

**Solution:** Make scripts executable:
```bash
chmod +x A1/build.sh A2/build.sh PE1/build.sh PE2/build.sh PE3/build.sh PE4/build.sh PE5/build.sh PE6/build.sh build_all.sh
```

### Bison/M4 Path Issues

**Old Windows batch scripts had M4 path problems.** The new bash scripts handle this automatically. If you encounter issues, ensure you're using **WSL 2** (not WSL 1):

```bash
wsl --list --verbose
```

Should show `* Ubuntu    Running 2`

---

## 📝 Example Workflow

```bash
# 1. Open WSL terminal
wsl

# 2. Navigate to project
cd /mnt/c/Users/vamsh/OneDrive/Desktop/compiler\ design\ assignment/compiler\ design\ assignment

# 3. Make all scripts executable
chmod +x *.sh A1/build.sh A2/build.sh PE1/build.sh PE2/build.sh PE3/build.sh PE4/build.sh PE5/build.sh PE6/build.sh

# 4. Build everything
bash build_all.sh

# 5. Run a specific exercise
cd A1
./parser < test.c
```

---

## ✅ Verification Checklist

- [ ] WSL 2 installed and running
- [ ] `flex --version` works
- [ ] `bison --version` works
- [ ] `clang --version` or `gcc --version` works
- [ ] All `build.sh` scripts are executable (`chmod +x`)
- [ ] `build_all.sh` completes without errors
- [ ] Individual exercises run successfully

---

## 📚 Further Reading

- **Flex Manual:** https://westes.github.io/flex/manual/
- **Bison Manual:** https://www.gnu.org/software/bison/manual/
- **LLVM/Clang:** https://clang.llvm.org/

---

**Happy Compiling! 🎉**
