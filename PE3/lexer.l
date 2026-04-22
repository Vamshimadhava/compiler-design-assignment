%{
#include "parser.tab.h"
#include <stdio.h>
#include <string.h>
#include <stdlib.h>

int yylineno_val = 1;
int yycol = 1;

void update_col() {
    yycol += yyleng;
}

%}

%option yylineno

DIGIT   [0-9]
LETTER  [a-zA-Z_]
ID      {LETTER}({LETTER}|{DIGIT})*
STR     \"([^\"\\]|\\.)*\"
CHAR    \'([^\'\\]|\\.)*\'

%%

"//".*                  { update_col(); }
"/*"([^*]|\*+[^*/])*\*+"/" { 
    for(int i=0; i<yyleng; i++) {
        if(yytext[i] == '\n') {
            yycol = 1;
        } else {
            yycol++;
        }
    }
}

[ \t]+                  { update_col(); }
\n                      { yycol = 1; }

"int"|"float"|"char"|"double"|"void"|"long"|"short" { 
    update_col(); 
    yylval.str = strdup(yytext); 
    return TYPE; 
}

"auto"|"static"|"extern"|"register" { 
    update_col(); 
    yylval.str = strdup(yytext); 
    return STORAGE; 
}

"struct"|"union"|"enum" { 
    update_col(); 
    yylval.str = strdup(yytext); 
    return AGGREGATE; 
}

"typedef" { update_col(); return TYPEDEF; }

"if"|"while"|"for"|"switch" {
    update_col(); 
    return KEYWORD_PAREN;
}

"else"|"do"|"return"|"break"|"continue"|"case"|"default" {
    update_col(); 
    return KEYWORD_SIMPLE;
}

{ID} { 
    update_col(); 
    yylval.str = strdup(yytext); 
    return ID; 
}

{DIGIT}+|({DIGIT}+"."{DIGIT}+) { 
    update_col(); 
    yylval.str = strdup(yytext); 
    return NUM; 
}

{STR}|{CHAR} { 
    update_col(); 
    yylval.str = strdup(yytext); 
    return STR_LIT; 
}

"+"|"-"|"*"|"/"|"%"|"="|"<"|">"|"!"|"&"|"|"|"^"|"~" { 
    update_col(); 
    return yytext[0]; 
}

"=="|"!="|">="|"<="|"&&"|"||"|"<<"|">>"|"->"|"++"|"--"|"+="|"-="|"*="|"/="|"%="|"&="|"|="|"^="|"<<="|">>=" {
    update_col();
    return OP;
}

"."|","|";"|"("|")"|"{"|"}"|"["|"]" { 
    update_col(); 
    return yytext[0]; 
}

. { update_col(); printf("Lexical Error: %s at line %d\n", yytext, yylineno); }

%%

int yywrap() { return 1; }
