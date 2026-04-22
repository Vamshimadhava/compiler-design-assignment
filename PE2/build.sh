#!/bin/bash

# PE2: Parser with Declarations & Expressions
# This script compiles and runs the parser that handles variable declarations and expressions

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
echo "PE2: Parser with Declarations"
echo "================================"

# Generate parser from grammar
echo "[1/3] Generating parser from parser.y..."
bison -d parser.y

# Generate lexer from lexer specification
echo "[2/3] Generating lexer from lexer.l..."
flex lexer.l

# Compile
echo "[3/3] Compiling..."
$CC -o parser lex.yy.c parser.tab.c

echo ""
echo "Build successful! Parser executable created: ./parser"
echo ""
echo "Usage: ./parser < test.c"
echo ""

# Run with test file
if [ -f "test.c" ]; then
    echo "Running with test.c..."
    ./parser < test.c
else
    echo "Note: test.c not found. Run manually with: ./parser < your_file.c"
fi
