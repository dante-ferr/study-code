#include <stdio.h>
#include <string.h>
#include "symtab.h"

int main(void) {
    char line[256];
    char cmd[16], name[MAX_NAME_LEN];
    int value;

    while (fgets(line, sizeof(line), stdin)) {
        if (sscanf(line, "%15s", cmd) != 1) continue;

        if (strcmp(cmd, "SET") == 0) {
            sscanf(line, "%15s %31s %d", cmd, name, &value);
            symtab_set(name, value);
            printf("OK\n");
        } else if (strcmp(cmd, "GET") == 0) {
            sscanf(line, "%15s %31s", cmd, name);
            int v;
            if (symtab_get(name, &v)) {
                printf("%s = %d\n", name, v);
            } else {
                printf("ERRO: variavel '%s' nao declarada\n", name);
            }
        }
    }
    return 0;
}
