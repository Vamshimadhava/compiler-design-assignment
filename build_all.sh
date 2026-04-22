#!/bin/bash

# Master Build Script for Compiler Design Assignment
# This script builds all assignments and exercises

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "╔════════════════════════════════════════════════════════════╗"
echo "║  Compiler Design Assignment - WSL Build Script             ║"
echo "╚════════════════════════════════════════════════════════════╝"
echo ""

# Function to build a single directory
build_directory() {
    local dir=$1
    local name=$2
    
    if [ -f "$SCRIPT_DIR/$dir/build.sh" ]; then
        echo "Building $name..."
        cd "$SCRIPT_DIR/$dir"
        bash build.sh
        if [ $? -eq 0 ]; then
            echo "✓ $name built successfully"
        else
            echo "✗ $name build failed"
            return 1
        fi
        echo ""
    else
        echo "⚠ Skipping $name (build.sh not found)"
        echo ""
    fi
}

# Build all assignments
build_directory "A1" "A1: Basic Lexer & Parser"
build_directory "A2" "A2: AST & ICG"
build_directory "PE1" "PE1: Comprehensive Lexer"
build_directory "PE2" "PE2: Parser with Declarations"
build_directory "PE3" "PE3: Symbol Table"
build_directory "PE4" "PE4: Expression Evaluation"
build_directory "PE5" "PE5: AST & Postorder Traversal"
build_directory "PE6" "PE6: Three-Address Code"

echo "╔════════════════════════════════════════════════════════════╗"
echo "║  Build Complete!                                           ║"
echo "╚════════════════════════════════════════════════════════════╝"
echo ""
echo "To run a specific exercise, navigate to its directory:"
echo "  cd A1 && ./parser < test.c"
echo "  cd PE1 && ./lexer test.c"
echo ""
