# 05 — Tabela de símbolos em C puro

## Contexto

A prova anterior (`../../references/prova-anterior-P1-extensao-E2.md`) pede
variáveis e comando de atribuição dentro do parser de expressões. Pra isso
o parser precisa guardar, em algum lugar, o valor de cada variável que já
foi atribuída — essa estrutura é a **tabela de símbolos**.

Este exercício é **C puro, sem flex nem bison** — o objetivo é só acertar a
estrutura de dados antes de integrá-la a um parser bison no exercício 06.
A tabela aqui guarda só `nome -> valor inteiro` (strings como valor entram
no exercício 07).

## Representação

Um array fixo de `Symbol` (nome + valor), com um contador de quantos
símbolos já estão em uso:

```c
typedef struct {
    char name[MAX_NAME_LEN];
    int value;
} Symbol;

extern Symbol table[MAX_SYMBOLS];
extern int table_size;
```

Não tem remoção — só inserir, atualizar e consultar. Procurar por um nome é
**busca linear** (percorrer o array comparando com `strcmp`) — não precisa
de nada mais sofisticado que isso pro tamanho dos programas da prova.

## Funções (`symtab.h` / `symtab.c`)

- `int symtab_lookup(const char *name)` — procura `name` na tabela.
  Retorna o índice (`0` a `table_size - 1`) se achar, ou `-1` se não achar.
- `void symtab_set(const char *name, int value)` — define a variável
  `name` com o valor `value`. Se `name` já existe na tabela, **atualiza**
  o valor (não duplica a entrada). Se não existe, **cria** uma entrada
  nova no final do array.
- `int symtab_get(const char *name, int *out_value)` — busca o valor de
  `name`. Se achar, guarda o valor em `*out_value` e retorna `1`. Se não
  achar, retorna `0` (sem tocar em `*out_value`).

`symtab_set` e `symtab_get` devem ser implementadas **usando**
`symtab_lookup` — não repita a busca linear três vezes.

## Programa de teste (`main.c`, já pronto — não precisa editar)

Lê comandos de `stdin`, um por linha:

- `SET nome valor` — chama `symtab_set` e imprime `OK`.
- `GET nome` — chama `symtab_get`; imprime `nome = valor` se achou, ou
  `ERRO: variavel 'nome' nao declarada` se não achou.

Exemplo:

```
entrada:              saída:
SET x 10               OK
SET y 20               OK
GET x                  x = 10
GET z                  ERRO: variavel 'z' nao declarada
SET x 99               OK
GET x                  x = 99
```

## Tarefa

Edite `symtab.c`. Há 3 lacunas marcadas com `/* TODO N: ... */`:

### TODO 1 — `symtab_lookup`

Percorra `table[0..table_size-1]` comparando `table[i].name` com `name`
usando `strcmp` (retorna `0` quando as strings são iguais). Se achar,
retorne `i`. Se o loop terminar sem achar, retorne `-1`.

### TODO 2 — `symtab_set`

Chame `symtab_lookup`. Se o índice retornado não for `-1`, a variável já
existe: só atualize `table[idx].value`. Se for `-1`, é uma variável nova:
copie o nome para `table[table_size].name` (use `strcpy`), defina
`table[table_size].value`, e **incremente `table_size`**.

### TODO 3 — `symtab_get`

Chame `symtab_lookup`. Se o índice for `-1`, retorne `0` sem alterar
`*out_value`. Senão, copie `table[idx].value` para `*out_value` e
retorne `1`.

## Rodando

```bash
make test
```
