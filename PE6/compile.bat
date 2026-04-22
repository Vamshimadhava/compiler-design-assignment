@echo off
set BISON_PKGDATADIR=C:\PROGRA~2\GnuWin32\share\bison
bison -d parser.y
flex lexer.l
gcc lex.yy.c parser.tab.c -o parser.exe
if errorlevel 1 (
    echo Compilation Failed!
    exit /b 1
)
parser.exe < test.c
