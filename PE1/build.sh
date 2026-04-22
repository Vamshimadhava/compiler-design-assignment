#!/bin/bash

# PE1: Comprehensive Lexer with Error Checking
# This script compiles and runs the lexer that detects various token types and errors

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
for tool in flex $CC; do
    if ! command -v $tool &> /dev/null; then
        echo "Error: $tool is not installed. Please install flex and $CC"
        exit 1
    fi
done

echo "================================"
echo "PE1: Comprehensive Lexer"
echo "================================"

# Generate lexer from lexer specification
echo "[1/2] Generating lexer from lexer.l..."
flex lexer.l

# Compile
echo "[2/2] Compiling..."
$CC -o lexer lex.yy.c

echo ""
echo "Build successful! Lexer executable created: ./lexer"
echo ""
echo "Usage: ./lexer <input_file>"
echo ""

# Run with test file
if [ -f "test.c" ]; then
    echo "Running with test.c..."
    ./lexer test.c
else
    echo "Note: test.c not found. Run manually with: ./lexer your_file.c"
fi
