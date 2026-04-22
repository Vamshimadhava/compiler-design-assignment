%{
#include "parser.tab.h"
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

int yycol = 1;

void update_col() {
    yycol += yyleng;
}
%}

%option yylineno

DIGIT   [0-9]
LETTER  [a-zA-Z_]
ID      {LETTER}({LETTER}|{DIGIT})*

%%

"//" { while(input() != '\n'); yycol = 1; }
"/*" {
    int c;
    while((c = input()) != 0) {
        if(c == '\n') yycol = 1;
        else yycol++;
        if(c == '*') {
            if((c = input()) == '/') break;
            else unput(c);
        }
    }
}

[ \t]+                  { update_col(); }
\n                      { yycol = 1; }

"int"|"float"           { 
    update_col(); 
    yylval.str = strdup(yytext); 
    return TYPE; 
}

{ID} { 
    update_col(); 
    yylval.str = strdup(yytext); 
    return ID; 
}

{DIGIT}+ { 
    update_col(); 
    yylval.ival = atoi(yytext); 
    return INT_NUM; 
}

{DIGIT}+"."{DIGIT}+ { 
    update_col(); 
    yylval.fval = atof(yytext); 
    return FLOAT_NUM; 
}

"+"|"-"|"*"|"/"|"="|";"|"("|")"|"," { 
    update_col(); 
    return yytext[0]; 
}

. { update_col(); printf("Lexical Error: %s at line %d\n", yytext, yylineno); }

%%

int yywrap() { return 1; }
