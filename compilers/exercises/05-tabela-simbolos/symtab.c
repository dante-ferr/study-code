#include <string.h>
#include "symtab.h"

Symbol table[MAX_SYMBOLS];
int table_size = 0;

int symtab_lookup(const char *name)
{
    /* TODO 1: percorra table[0..table_size-1] comparando table[i].name
       com name (strcmp). Retorne i se achar, -1 se nao achar. */

    for (int i = 0; i < table_size; i++)
    {
        if (strcmp(table[i].name, name) == 0)
            return i;
    }

    return -1;
}

void symtab_set(const char *name, int value)
{
    /* TODO 2: use symtab_lookup. Se achou (idx != -1), atualize
       table[idx].value. Se nao achou, copie o nome (strcpy) e o valor
       para table[table_size] e incremente table_size. */

    int lookup_i = symtab_lookup(name);
    if (lookup_i != -1)
    {
        table[lookup_i].value = value;
    }
    else
    {
        strcpy(table[table_size].name, name);
        table[table_size].value = value;
        table_size++;
    }
}

int symtab_get(const char *name, int *out_value)
{
    /* TODO 3: use symtab_lookup. Se nao achou, retorne 0. Se achou,
       copie table[idx].value para *out_value e retorne 1. */

    int lookup_i = symtab_lookup(name);
    if (lookup_i != -1)
    {
        *out_value = table[lookup_i].value;
        return 1;
    }

    return 0;
}
