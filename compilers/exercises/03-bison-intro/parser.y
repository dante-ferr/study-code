%{
#include <stdio.h>
int yylex(void);
void yyerror(const char *s);
%}

%union {
    int ival;
}

%token <ival> NUM

/* TODO 1: declarar precedencia/associatividade dos operadores.
   dica: duas linhas, "%left PLUS MINUS" e "%left TIMES DIV", na ordem
   certa (a ultima declarada tem prioridade maior). */

%left PLUS MINUS
%left TIMES DIV

%type <ival> expr

%%

programa:
    expr '\n'   { printf("Resultado: %d\n", $1); }
    ;

expr:
      expr PLUS expr   { $$ = $1 + $3; /* TODO 2: soma. dica: $$ = $1 + $3; */ }
    | expr MINUS expr  { $$ = $1 - $3; /* TODO 3: subtracao */ }
    | expr TIMES expr  { $$ = $1 * $3; /* TODO 4: multiplicacao */ }
    | expr DIV expr    { $$ = $1 / $3; /* TODO 5: divisao */ }
    | NUM              { $$ = $1; }
    ;

%%

void yyerror(const char *s) {
    printf("Erro de sintaxe\n");
}

int main(void) {
    yyparse();
    return 0;
}
