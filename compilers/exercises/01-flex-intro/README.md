# 01 — Flex intro: classificando caracteres

## Objetivo

Aprender a estrutura mínima de um arquivo `.l` do flex:

```
%{
  /* código C que vai para o topo do arquivo gerado */
%}

<definições de nomes, opcional>

%%
<regra regex>   { <ação em C> }
...
%%
<funções auxiliares em C, incluindo main()>
```

Cada **regra** é um par `regex { ação }`. Quando a entrada casa com o regex,
o flex executa a ação em C. Dentro da ação você tem acesso a:

- `yytext` — string com o texto que casou (lexema).
- `yyleng` — tamanho desse texto.

A função gerada pelo flex é `yylex()`. Ela lê da entrada padrão (ou de
`yyin`) e, a cada chamada, roda a ação da primeira regra que casar e
**retorna** se a ação tiver um `return`; senão continua para o próximo
token internamente (chamadas sem `return` não retornam pro `main`).

## Tarefa

Edite `lexer.l`. O programa deve ler texto da entrada padrão e, para cada
"token" encontrado, imprimir uma linha classificando-o:

- sequência de dígitos (`[0-9]+`) → `NUMERO: <texto>`
- sequência de letras (`[a-zA-Z]+`) → `PALAVRA: <texto>`
- espaço ou tab → ignorar (não imprime nada)
- quebra de linha (`\n`) → ignorar
- qualquer outro caractere único → `OUTRO: <texto>`

Há 4 lacunas marcadas com `/* TODO */` no arquivo `lexer.l`. O `main()` já
está pronto (chama `yylex()` em loop até o fim da entrada).

## Dicas

- Regex do flex é parecido com regex comum: `[0-9]+`, `[a-zA-Z]+`, `.` (um
  caractere qualquer), `\n`.
- Para "ignorar" um token, a ação pode ser vazia: `{ }` ou nem usar `return`.
- `printf` funciona normalmente dentro das ações.
- A ordem das regras importa só em caso de ambiguidade (o flex usa a regra
  que casa o texto mais longo; em empate, a que vem primeiro no arquivo).

## Rodando

```bash
make test
```

Isso compila `lexer.l` com flex+gcc e roda contra os casos em `tests/`.
