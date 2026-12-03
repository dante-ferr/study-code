# 03 — Bison intro: calculadora com precedência

## Objetivo

Aprender a estrutura mínima de um arquivo `.y` do bison:

```
%{
  /* codigo C */
%}

%union { ... }          <- tipos possiveis pro valor semantico de um token/regra
%token <campo> NOME      <- declara um token que carrega um valor desse tipo
%left / %right NOME...   <- declara precedencia e associatividade
%type <campo> regra      <- tipo do valor semantico de uma regra da gramatica

%%
regra: alternativa1 { acao }
     | alternativa2 { acao }
     ;
%%

/* codigo C: yyerror(), main() */
```

Dentro de uma ação, `$$` é o valor semântico da regra atual (o que ela
"retorna"), e `$1`, `$2`, `$3`... são os valores semânticos dos símbolos do
lado direito da regra, na ordem em que aparecem.

A **precedência** entre operadores em bison é declarada por **ordem**: a
última linha `%left`/`%right` declarada tem prioridade **maior**. Ou seja,
se `*` deve "prender" mais forte que `+`, a linha de `*` vem depois.

Este exercício já tem o `lexer.l` completo (ele retorna os tokens `NUM`,
`PLUS`, `MINUS`, `TIMES`, `DIV`, e o caractere `'\n'` literal). Sua tarefa é
só no `parser.y`.

## Tarefa

Edite `parser.y`. Há 5 lacunas marcadas com `/* TODO */`:

- **TODO 1**: declare a precedência dos 4 operadores com `%left`, na ordem
  certa (soma/subtração têm prioridade menor que multiplicação/divisão).
- **TODO 2 a 5**: as ações de cada regra de operador (`expr PLUS expr`,
  etc). Pense em `$1`, `$2`, `$3` — qual deles é o operando esquerdo, qual é
  o direito, e o que `$2` seria aqui (dica: você nem precisa usá-lo).

O programa lê uma expressão por linha e imprime `Resultado: N`. Se houver
erro de sintaxe, imprime `Erro de sintaxe`.

## Rodando

```bash
make test
```
