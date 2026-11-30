%{
#include <stdio.h>
%}

%%

[0-9]+(\.[0-9]+)?   { printf("<token: 1, lexema: %s>\n", yytext); }

"+"         { printf("<token: 2>\n"); }

"-"         { printf("<token: 3>\n"); }

"*"         { printf("<token: 4>\n"); }

"/"         { printf("<token: 5>\n"); }

[ \t]       { }

\n          { }

.           { printf("<token: 6, lexema: %s>\n", yytext); }

%%

int main(void) {
    yylex();
    return 0;
}

int yywrap(void) {
    return 1;
}
