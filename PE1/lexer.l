%{
#include <stdio.h>

int token_count = 0;
%}

DIGIT   [0-9]
LETTER  [a-zA-Z_]
ID      {LETTER}({LETTER}|{DIGIT})*

%%

[ \t\n]+ ;

"//".* ;
"/*"([^*]|\*+[^*/])*\*+"/" ;

{DIGIT}+{LETTER}+({LETTER}|{DIGIT})* { printf("LEXICAL_ERROR: invalid identifier %s\n", yytext); }

\"[^\"\n]*\n { printf("LEXICAL_ERROR: unterminated string\n"); }


\'[^\'\n]*\n { printf("LEXICAL_ERROR: unterminated char literal\n"); }


"auto"|"break"|"case"|"char"|"const"|"continue"|"default"|"do"|"double"|"else"|"enum"|"extern"|"float"|"for"|"goto"|"if"|"int"|"long"|"register"|"return"|"short"|"signed"|"sizeof"|"static"|"struct"|"switch"|"typedef"|"union"|"unsigned"|"void"|"volatile"|"while" { token_count++; printf("KEYWORD: %s\n", yytext); }


{ID} { token_count++; printf("IDENTIFIER: %s\n", yytext); }


{DIGIT}+ { token_count++; printf("CONSTANT: %s\n", yytext); }

\"([^\\\n]|(\\.))*\" { token_count++; printf("STRING_LITERAL: %s\n", yytext); }


\'.\' { token_count++; printf("CHAR_LITERAL: %s\n", yytext); }

"+"|"-"|"*"|"/"|"%"|"="|"=="|"!="|">"|"<"|">="|"<="|"&&"|"||"|"<<"|">>"|"+="|"-="|"*="|"/=" { token_count++; printf("OPERATOR: %s\n", yytext); }


";"|","|"("|")"|"{"|"}"|"["|"]" { token_count++; printf("PUNCTUATOR: %s\n", yytext); }

. { printf("LEXICAL_ERROR: illegal character %s\n", yytext); }

%%

int yywrap(){ return 1; }

int main(int argc,char *argv[])
{
    if(argc>1)
        yyin=fopen(argv[1],"r");

    yylex();
    printf("TOTAL_TOKENS: %d\n", token_count);
    return 0;
}