%{
#include <stdio.h>
%}

%%

"#"[ \t]*[a-zA-Z_]+            { printf("Preprocessor Directive: %s\n", yytext); }
"<"[a-zA-Z0-9_/]+".h">         { printf("Header File: %s\n", yytext); }
int|float|char|double|long|short|void  { printf("Data Type: %s\n", yytext); }
if|else|for|while|do|return|break|continue { printf("Keyword: %s\n", yytext); }
"=="|"!="|"<="|">="|"<"|">"    { printf("Relational Operator: %s\n", yytext); }
"//".*                         { printf("Single-line Comment: %s\n", yytext); }
"/*"([^*]|\*+[^*/])*\*+"/"     { printf("Multi-line Comment: %s\n", yytext); }
[0-9]+                         { printf("Digit: %s\n", yytext); }
[a-zA-Z_][a-zA-Z0-9_]*         { printf("Identifier: %s\n", yytext); }
[ \t\n]+                       ;
.                              { printf("Other: %s\n", yytext); }

%%

int main() {
    yylex();
    return 0;
}

int yywrap() {
    return 1;
}

