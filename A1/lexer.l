%{
#include "parser.tab.h"
#include <stdio.h>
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

"for"           { return FOR; }
"switch"        { return SWITCH; }
"case"          { return CASE; }
"default"       { return DEFAULT; }
"break"         { return BREAK; }
"&&"            { return AND; }
"||"            { return OR; }
"++"            { return INC; }
"--"            { return DEC; }
":"             { return ':'; }
"["             { return '['; }
"]"             { return ']'; }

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

.               { /* silently ignore unknown characters */ }

%%
int yywrap(){ return 1; }