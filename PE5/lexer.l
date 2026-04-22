%{
#include "parser.tab.h"
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

void yyerror(const char* s);
%}

%option yylineno

DIGIT   [0-9]
LETTER  [a-zA-Z_]
ID      {LETTER}({LETTER}|{DIGIT})*

%%

[ \t]+                  { /* ignore whitespace */ }
\n                      { return '\n'; }

{ID}                    { 
    yylval.str = strdup(yytext); 
    return ID; 
}

{DIGIT}+                { 
    yylval.ival = atoi(yytext); 
    return NUM; 
}

"+"|"-"|"*"|"/"|"("|")" { 
    return yytext[0]; 
}

.                       { printf("Lexical Error: %s at line %d\n", yytext, yylineno); }

%%

int yywrap() { return 1; }
