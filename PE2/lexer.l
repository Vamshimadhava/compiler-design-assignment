%{
#include "parser.tab.h"
#include <stdio.h>
#include <string.h>
%}

%option yylineno

DIGIT   [0-9]
LETTER  [a-zA-Z_]
ID      {LETTER}({LETTER}|{DIGIT})*

%%

[ \t]+          { /* skip whitespace */ }
\n              { /* skip newlines */ }

"//".*          { /* skip single-line comments */ }
"/*"([^*]|\*+[^*/])*\*+"/" { /* skip multi-line comments */ }

"int"|"float"|"char"|"double" { return TYPE; }

"if"            { return IF; }
"else"          { return ELSE; }
"do"            { return DO; }
"while"         { return WHILE; }

{ID}            { return ID; }

{DIGIT}+        { return NUM; }

"+"             { return PLUS; }
"-"             { return MINUS; }
"*"             { return MUL; }
"/"             { return DIV; }

"="             { return ASSIGN; }

">"|"<"|">="|"<="|"=="|"!=" { return RELOP; }

";"             { return ';'; }
","             { return ','; }
"("             { return '('; }
")"             { return ')'; }
"{"             { return '{'; }
"}"             { return '}'; }

\"[^\"\n]*\"    { /* skip string literals */ }
\'.\' 		    { /* skip character literals */ }

.               { /* ignore unknown characters instead of reporting them */ }

%%
int yywrap(){ return 1; }