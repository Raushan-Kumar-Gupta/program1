%{ 
#include<stdio.h> 
#include<string.h> 
int i = 0; 
%} 
%% 
[^\n \t]+ {i++;}
%% 

int yywrap(void){} 

int main() 
{ 
	// The function that starts the analysis 
	yylex(); 
	printf("count = %d", i);
	return 0; 
}


