%token ADD
%token MINUS
%token TIMES
%token DIV

%%

expr
: expr ADD expr
| expr MINUS expr
| expr TIMES expr
| expr DIV expr
| num

%%