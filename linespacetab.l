%{
#include<stdio.h>
#include<string.h>
int lc=0, sc=0, tc=0, wc=0, cc=0;
%}

%%
[\n] {lc++; cc+=yyleng;}
[\t] {tc++; cc+=yyleng;}
[ ] {sc++; cc+=yyleng;}
[^ \n\t]+ {wc++; cc+=yyleng;}
%%

int main(){

	printf("enter a sentence");
	yylex();
	printf("lc=%d sc=%d tc=%d wc=%d cc=%d", lc, sc, tc, wc, cc);
	return 0;
}
