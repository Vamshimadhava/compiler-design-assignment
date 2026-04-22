#!/bin/bash

# PE3: Symbol Table with Hash Table
# This script compiles and runs the parser with symbol table generation

set -e  # Exit on error

# Detect compiler (prefer clang, fallback to gcc)
if command -v clang &> /dev/null; then
    CC="clang"
    echo "Using Clang compiler"
else
    CC="gcc"
    echo "Using GCC compiler"
fi

# Check for required tools
for tool in bison flex $CC; do
    if ! command -v $tool &> /dev/null; then
        echo "Error: $tool is not installed. Please install flex, bison, and $CC"
        exit 1
    fi
done

echo "================================"
echo "PE3: Symbol Table"
echo "================================"

# Generate parser from grammar
echo "[1/4] Generating parser from parser.y..."
bison -d parser.y

# Generate lexer from lexer specification
echo "[2/4] Generating lexer from lexer.l..."
flex lexer.l

# Compile symbol table module
echo "[3/4] Compiling symbol table module..."
$CC -c symtab.c -o symtab.o

# Final compilation
echo "[4/4] Linking..."
$CC -o parser lex.yy.c parser.tab.c symtab.o

echo ""
echo "Build successful! Parser executable created: ./parser"
echo ""
echo "Usage: ./parser < test.c"
echo "Output: symbol_table.txt will be generated"
echo ""

# Run with test file
if [ -f "test.c" ]; then
    echo "Running with test.c..."
    ./parser < test.c
    echo ""
    echo "Symbol table written to: symbol_table.txt"
else
    echo "Note: test.c not found. Run manually with: ./parser < your_file.c"
fi
