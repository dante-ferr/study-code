# 02 — Tokenizador de expressões aritméticas (espelha o E1)

## Objetivo

Isso é bem próximo do exercício real E1 do curso: um lexer que reconhece
números (inteiros e reais) e os operadores `+ - * /`, classificando cada
token com um **código numérico**, e reportando **erro léxico** para
qualquer caractere que não se encaixe em nenhum token válido.

## Tabela de tokens

| código | significado |
|--------|-------------|
| 1      | NUM (número inteiro ou real) |
| 2      | PLUS (`+`) |
| 3      | MINUS (`-`) |
| 4      | TIMES (`*`) |
| 5      | DIV (`/`) |
| 6      | ERROR (erro léxico) |

## Formato de saída

- Para números: `<token: 1, lexema: 123>` (o lexema é o texto exato lido,
  ex: `3.5`, `42`).
- Para operadores: `<token: N>` (sem lexema, já que é sempre o mesmo
  caractere).
- Para erro léxico: `<token: 6, lexema: X>`, onde `X` é o caractere que não
  foi reconhecido.

Importante: **um erro léxico não para o programa**. Ele imprime a linha de
erro e continua tokenizando o resto da entrada normalmente.

## Pegadinha dos números reais

Um número real válido é `[0-9]+(\.[0-9]+)?` — ou seja, dígitos, opcionalmente
seguidos de um ponto **com pelo menos um dígito depois**. Pense no que
acontece com entradas como:

- `.5` → o `.` sozinho não casa com nenhuma regra de número (que exige
  começar com dígito). Vira token de erro. Os dígitos depois (`5`) são
  lidos normalmente como um novo NUM.
- `3.` → a regra de número vai casar só o `3` (o grupo do ponto é opcional
  e exige dígito depois, que não tem aqui). O `.` sobra separado e também
  vira erro léxico.

Ou seja: você **não precisa** de uma regra especial para "número malformado"
— a regra de NUM mais o catch-all de erro já cobrem os dois casos acima
naturalmente, se a regra de NUM estiver certa. Pense em por que, antes de
escrever o código.

## Tarefa

Edite `lexer.l`. Há 5 lacunas marcadas com `/* TODO */` — em todas, a regex
já está pronta, falta só o `printf` certo dentro da ação:

- **TODO A**: número — regex `[0-9]+(\.[0-9]+)?`, imprime com lexema.
- **TODO B1-B4**: um para cada operador (`+ - * /`), cada um já tem a regex
  como string literal (ex: `"+"`), só falta o `printf` com o código certo
  (sem lexema, já que o operador é sempre o mesmo caractere).

O resto (espaço/tab/newline ignorados, catch-all de erro, `main()`) já está
pronto, igual ao exercício anterior.

## Rodando

```bash
make test
```
