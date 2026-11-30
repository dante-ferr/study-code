%{
#include <stdio.h>
%}

%%

[0-9]+      { printf("NUMERO: %s\n", yytext); }

[a-zA-Z]+   { printf("PALAVRA: %s\n", yytext); }

[ \t]       { }

\n          { }

.           { printf("OUTRO: %s\n", yytext); }

%%

int main(void) {
    yylex();
    return 0;
}

int yywrap(void) {
    return 1;
}
