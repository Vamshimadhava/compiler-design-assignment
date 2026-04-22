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

[ \t\n]+        { }

"do"            { return DO; }
"while"         { return WHILE; }
"if"            { return IF; }
"else"          { return ELSE; }

"<="            { yylval.str = strdup(yytext); return RELOP; }
">="            { yylval.str = strdup(yytext); return RELOP; }
"=="            { yylval.str = strdup(yytext); return RELOP; }
"!="            { yylval.str = strdup(yytext); return RELOP; }
"<"             { yylval.str = strdup(yytext); return RELOP; }
">"             { yylval.str = strdup(yytext); return RELOP; }

"+"             { return '+'; }
"-"             { return '-'; }
"*"             { return '*'; }
"/"             { return '/'; }
"="             { return '='; }
"("             { return '('; }
")"             { return ')'; }
"{"             { return '{'; }
"}"             { return '}'; }
";"             { return ';'; }

{DIGIT}+        { yylval.str = strdup(yytext); return NUM; }
{ID}            { yylval.str = strdup(yytext); return ID; }

.               { printf("Lexical Error: %s\n", yytext); }

%%
int yywrap() { return 1; }
