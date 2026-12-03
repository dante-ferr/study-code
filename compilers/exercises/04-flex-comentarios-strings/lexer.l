%{
#include <stdio.h>
%}

%%

[0-9]+                  { printf("<token: 1, lexema: %s>\n", yytext); }

[a-zA-Z_][a-zA-Z0-9_]*  { printf("<token: 3, lexema: %s>\n", yytext); /* TODO 1: imprimir "<token: 3, lexema: %s>\n" usando yytext */ }

\"[^\"\n]*\"            { printf("<token: 2, lexema: %.*s>\n", strlen(yytext) - 2, yytext + 1); /* TODO 2: imprimir "<token: 2, lexema: ...>\n" sem as aspas,
                             usando yytext + 1 e o formato %.*s (veja o README) */ }

    /* TODO 3: escreva aqui a regra inteira (regex + acao) para comentarios
       que comecam com "\\" e vao ate o fim da linha. Acao: ignorar. */

\\\\.*                  { }

[ \t]                   { }

\n                      { }

.                       { printf("<token: 4, lexema: %s>\n", yytext); }

%%

int main(void) {
    yylex();
    return 0;
}

int yywrap(void) {
    return 1;
}
 