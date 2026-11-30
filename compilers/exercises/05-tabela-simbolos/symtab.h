#ifndef SYMTAB_H
#define SYMTAB_H

#define MAX_SYMBOLS 100
#define MAX_NAME_LEN 32

typedef struct
{
    char name[MAX_NAME_LEN];
    int value;
} Symbol;

extern Symbol table[MAX_SYMBOLS];
extern int table_size;

/* Procura "name" na tabela. Retorna o indice se achar, ou -1 se nao achar. */
int symtab_lookup(const char *name);

/* Define (cria ou atualiza) a variavel "name" com o valor "value". */
void symtab_set(const char *name, int value);

/* Busca o valor de "name". Se achar, guarda em *out_value e retorna 1.
   Se nao achar, retorna 0 (e *out_value fica indefinido). */
int symtab_get(const char *name, int *out_value);

#endif
