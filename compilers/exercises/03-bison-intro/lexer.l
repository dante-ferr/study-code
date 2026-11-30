%{
#include "parser.tab.h"
%}

%%

[0-9]+      { yylval.ival = atoi(yytext); return NUM; }
"+"         { return PLUS; }
"-"         { return MINUS; }
"*"         { return TIMES; }
"/"         { return DIV; }
[ \t]       { }
\n          { return '\n'; }
.           { }

%%

int yywrap(void) { return 1; }
