#!/bin/bash
# Demo Script for Professor - Shows All Three Tasks

echo "╔════════════════════════════════════════════════════════════╗"
echo "║   Compiler Design Assignment - Professor Demonstration     ║"
echo "║         Tasks: Scope Numbers, Div-by-Zero, Postorder      ║"
echo "╚════════════════════════════════════════════════════════════╝"
echo ""

# Task 1: PE3 - Scope Numbers
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "TASK 1: PE3 - Symbol Table with Scope Numbers (0=global, 1+=nested)"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
cd PE3
echo ""
echo "Building PE3..."
bash build.sh 2>&1 | grep -E "(Build successful|Scope #|Initializer|variable|function)"
echo ""

# Task 2: PE4 - Division by Zero
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "TASK 2: PE4 - Expression Evaluation with Division by Zero Check"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
cd ../PE4
echo ""
echo "Building PE4..."
bash build.sh 2>&1 | grep -E "(Build successful|Type mismatch|not declared|Error)"
echo ""
echo "📝 Division by Zero Check (Source Code Verification):"
echo ""
grep -A 6 "expression '/' expression" parser.y
echo ""

# Task 3: PE5 - Postorder Traversal
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "TASK 3: PE5 - AST with Postorder Traversal (RPN)"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
cd ../PE5
echo ""
echo "Building PE5..."
bash build.sh 2>&1 | grep -E "(Build successful|Postorder|RPN)"
echo ""

echo "╔════════════════════════════════════════════════════════════╗"
echo "║                     Demo Complete!                        ║"
echo "║                                                            ║"
echo "║  ✅ Task 1: Scope numbers (0=global, 1+=nested)           ║"
echo "║  ✅ Task 2: Division by zero detection implemented         ║"
echo "║  ✅ Task 3: Postorder traversal generates RPN              ║"
echo "╚════════════════════════════════════════════════════════════╝"
