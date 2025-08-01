%{
#include <stdio.h>
%}

/* Declare a start condition for multi-line comment */
%x COMMENT

%%

"/*"              { BEGIN(COMMENT); }          // Enter COMMENT state
<COMMENT>"*/"     { BEGIN(INITIAL); }          // Exit COMMENT state
<COMMENT>.|\n     ;                            // Skip all inside multiline comment

"//".*            ;                            // Skip single-line comments

.|\n              { ECHO; }                    // Copy everything else

%%

int yywrap() {
    return 1;
}

int main(int argc, char **argv) {
    if (argc < 2) {
        printf("Usage: %s <input_file>\n", argv[0]);
        return 1;
    }

    yyin = fopen(argv[1], "r");
    if (!yyin) {
        perror("Cannot open input file");
        return 1;
    }

    yyout = fopen("out.c", "w");
    if (!yyout) {
        perror("Cannot open output file");
        return 1;
    }

    yylex();

    fclose(yyin);
    fclose(yyout);
    return 0;
}
