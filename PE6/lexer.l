%{
#include "parser.tab.h"
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
%}

%option yylineno

DIGIT   [0-9]
LETTER  [a-zA-Z_]
ID      {LETTER}({LETTER}|{DIGIT})*

%%

[ \t\n]+        { /* skip whitespace */ }
{DIGIT}+        { yylval.str = strdup(yytext); return NUM; }
{ID}            { yylval.str = strdup(yytext); return ID; }
"+"             { return '+'; }
"-"             { return '-'; }
"*"             { return '*'; }
"/"             { return '/'; }
"="             { return '='; }
"("             { return '('; }
")"             { return ')'; }
";"             { return ';'; }
.               { /* silently ignore unknown characters */ }

%%
int yywrap() { return 1; }
