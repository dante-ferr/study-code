# 04 — Flex: identificadores, strings e comentários

## Contexto

Isso vem direto de um enunciado de prova anterior da disciplina (ver
`../../references/prova-anterior-P1-extensao-E2.md`): a prova pedia pra
estender um parser de expressões com comentários de uma linha, strings e
variáveis. Este exercício foca só na parte de **análise léxica** disso
(identificadores e strings e comentários) — variáveis/atribuição vêm nos
próximos exercícios.

## Tabela de tokens

| código | significado |
|--------|-------------|
| 1      | NUM (número inteiro) |
| 2      | STRING (texto entre aspas duplas) |
| 3      | IDENT (identificador — nome de variável) |
| 4      | ERROR (erro léxico) |

Comentários não geram token — são completamente ignorados, igual espaço
ou quebra de linha.

## Formato de saída

- `<token: 1, lexema: 42>` — para números.
- `<token: 3, lexema: abc>` — para identificadores.
- `<token: 2, lexema: ola mundo>` — para strings. **Importante: o lexema
  não inclui as aspas**, só o conteúdo entre elas.
- `<token: 4, lexema: X>` — erro léxico.

## Tarefa

Edite `lexer.l`. Há 4 lacunas:

### TODO 1 e TODO 2 — identificador e string (ação em branco)

A regex já está pronta nas duas, só falta o `printf`:

- Identificador: regra `[a-zA-Z_][a-zA-Z0-9_]*` — igual ao padrão
  `PALAVRA`/`NUM` dos exercícios anteriores, só muda o texto do `printf`.

- String: regra `\"[^\"\n]*\"` (lê: aspas, qualquer coisa que não seja
  aspas nem quebra de linha, aspas de novo). O problema é que `yytext`
  aqui inclui as aspas — por exemplo, para a entrada `"ola"`, `yytext` é
  literalmente `"ola"` (5 caracteres, aspas inclusas) e `yyleng` é `5`.
  Você quer imprimir só `ola` (sem as aspas).

  Dica: `yytext + 1` é um ponteiro para o primeiro caractere **depois**
  da aspas de abertura. E o formato `%.*s` do `printf` imprime uma string
  limitando a um número de caracteres que você passa como argumento
  **antes** da string — por exemplo `printf("%.*s", 3, "abcdef")` imprime
  `abc`. Quantos caracteres você quer imprimir aqui, em função de
  `yyleng`?

### TODO 3 — comentário (regra inteira, regex e ação)

Essa é a mais interessante. Comentários começam com **dois caracteres de
barra invertida** (`\\`) e vão até o fim da linha. Você precisa escrever a
regra inteira (regex **e** ação) do zero, na área indicada.

A pegadinha é a barra invertida ser também o caractere de **escape** nas
regex do flex (igual em C). Então:

- Para casar **um** caractere `\` literal na entrada, você escreve `\\`
  no arquivo `.l` (duas barras — a primeira "escapa" a segunda, dizendo
  "isso é uma barra de verdade, não um escape de outra coisa").
- Para casar **dois** caracteres `\` literais seguidos, você precisa de
  **dois** desses pares — ou seja, 4 caracteres de barra invertida no
  arquivo.
- Depois disso, você quer casar "qualquer coisa até o fim da linha". Qual
  regex do exercício 01 fazia "qualquer caractere" (menos quebra de
  linha)? Combine isso com `*` (zero ou mais).
- A ação é só ignorar (acao vazia), igual espaço/tab/newline.

Uma linha em branco indentada marca onde você deve escrever essa regra
(uma linha indentada dentro da seção de regras do flex não é interpretada
como regra — é copiada como código C — então ela não quebra a compilação
enquanto você não a substitui).

## Rodando

```bash
make test
```
