%{
#include<stdio.h>
#include<string.h>
void check(char *);
%}

%%
[a-zA-Z]+ {check(yytext);}

%%



int main(){
	yylex();
		
return 0;
}

void check(char * str){

	FILE *fp;
	char temp[30];
	fp = fopen("input.txt", "r");
	int flag = 1;
	while((fscanf(fp, "%s", temp))!=EOF){
		if(!(strcmp(temp, str))){
			printf("found");
			flag=0;
		}
	}
	if(flag){
		printf("not found");
	}
	
}

