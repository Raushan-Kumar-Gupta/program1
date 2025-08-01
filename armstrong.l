%{
#include<stdio.h>
#include<math.h>
#include<string.h>
void check(char *);
%}

%%
[0-9]* {check(yytext);}
%%

int main(){
	extern FILE *yyin;
	yyin = fopen("num", "r");
	if(!yyin){
	printf("file not found");
	return 1;
	}
	yylex();
	fclose(yyin);
	return 0;
}

void check(char *a){
	int len = strlen(a);
	int num = 0;
	for(int i=0; i<len; i++){
		num=num*10+(a[i]-'0');
	}
	int x = num;
	int sum = 0;
	while(x>0){
		int last = x%10;
		sum=sum+pow(last, len);
		x=x/10;
	}
	if(sum==num){
		printf("palindrome");
	}
	else{
		printf("not");
	}
	

}
