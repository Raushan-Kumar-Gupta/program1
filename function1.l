%{
#include <stdio.h>
%}

%%

[a-zA-Z_][a-zA-Z0-9_]*[ \t]*\([ \t]*\) {
    printf("Function without argument: %s\n", yytext);
}

[a-zA-Z_][a-zA-Z0-9_]*[ \t]*\([ \t]*[a-zA-Z_][a-zA-Z0-9_]*[ \t]*\) {
    printf("Function with one argument: %s\n", yytext);
}

[a-zA-Z_][a-zA-Z0-9_]*[ \t]*\([ \t]*[a-zA-Z_][a-zA-Z0-9_]*[ \t]*,[^)]*\) {
    printf("Function with multiple arguments: %s\n", yytext);
}

.|\n ;

%%

int yywrap() { return 1; }

int main() {
    printf("Enter functions:\n");
    yylex();
    return 0;
}

