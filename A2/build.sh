#!/bin/bash

# A2: AST & Intermediate Code Generation
# This script compiles and runs the parser with AST and ICG output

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
echo "A2: AST & ICG Generation"
echo "================================"

# Generate parser from grammar
echo "[1/4] Generating parser from parser.y..."
bison -d parser.y

# Generate lexer from lexer specification
echo "[2/4] Generating lexer from lexer.l..."
flex lexer.l

# Compile AST functions
echo "[3/4] Compiling AST module..."
$CC -c ast.c -o ast.o

# Final compilation with AST
echo "[4/4] Linking..."
$CC -o parser lex.yy.c parser.tab.c ast.o

echo ""
echo "Build successful! Parser executable created: ./parser"
echo ""
echo "Usage: ./parser < test.c"
echo ""

# Run with test file
if [ -f "test.c" ]; then
    echo "Running with test.c..."
    echo "--- AST Output ---"
    ./parser < test.c
else
    echo "Note: test.c not found. Run manually with: ./parser < your_file.c"
fi
