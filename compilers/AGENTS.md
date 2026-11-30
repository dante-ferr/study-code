# compilers — guia de estudo (MATA61, Compiladores)

> **Se você é um agente/chat novo continuando este trabalho (sem memória da
> conversa que criou este arquivo): leia este documento inteiro antes de
> fazer qualquer coisa.** Ele é a fonte de verdade do que já foi decidido,
> o que já foi feito, e o que vem a seguir. Não presuma nada que não esteja
> aqui ou nos arquivos referenciados — em especial, **não refaça o roteiro
> do zero**: olhe a seção "Progresso" para saber exatamente onde parou.

## Próximo passo imediato

Se o usuário disser só **"faça o próximo exercício"**: `05-tabela-simbolos`
já foi **resolvido pelo usuário**. O próximo a **criar** é
**`exercises/06-bison-comandos`** (ver roadmap na seção "Progresso" e o
checklist da skill `mata61-prep-repo`, carregada automaticamente deste
repositório — ver nota em "Como criar um novo exercício" abaixo). Não
pergunte confirmação sobre o que fazer — isso já está decidido; só
pergunte se algo técnico for ambíguo na hora de montar o exercício.

## Objetivo deste repositório

Preparar a Prova 1 da disciplina MATA61 (prova em **2026-12-02**), praticando
na prática a sintaxe de **flex** e **bison** através de exercícios pequenos e
progressivos, no estilo [rustlings](https://github.com/rust-lang/rustlings):
cada exercício é um projeto minúsculo, isolado, que compila/roda contra testes
automáticos, e evolui para exercícios mais elaborados conforme os conceitos
são dominados.

Ponto de partida: o usuário entende só o básico da teoria de compiladores e
não tinha prática nenhuma com a sintaxe de flex/bison antes de começar este
repositório.

## O que a prova realmente cobra (importante — leia antes de planejar)

A suposição inicial era que a prova seguiria o formato dos exercícios
oficiais do curso, da org GitHub
[MATA61-20262](https://github.com/MATA61-20262): **E1** (análise léxica),
**E2** (análise sintática descendente, parser para expressões aritméticas),
**E4** (bison na prática — parênteses, número negativo, avaliação), **E5**
(construção de AST / tradução dirigida por sintaxe). Isso ainda é a base
necessária (sintaxe de flex/bison, gramáticas, ações semânticas), mas **o
usuário anexou dois enunciados de provas de semestres anteriores da mesma
professora** (`references/prova-anterior-P1-extensao-E2.md` e
`references/prova-anterior-P2-compL-semantica.md`), que mudam o alvo final:

- A **Prova 1** de um semestre anterior não era "resolva um E1/E2/E4/E5
  isolado" — era **uma extensão do E2** (o parser de expressões), pedindo
  para adicionar: comentários de uma linha (`\\`), strings entre aspas
  duplas, **variáveis**, **comando de atribuição**, **comando `print`**
  (para strings e inteiros), e duas funções pré-definidas sobre strings:
  `concat(s1, s2, ...)` e `length(s)`. Ou seja: não é só "parsear uma
  expressão e dizer se tem erro" — é **ler um programinha com múltiplos
  comandos** (atribuição, print) sobre uma linguagem com dois tipos
  (inteiro e string) e variáveis guardadas numa espécie de tabela de
  símbolos.
- A **Prova 2** (mais avançada, não necessariamente o nosso alvo imediato
  dado o prazo) era sobre uma linguagem de brinquedo `compL--` com `if`,
  `while`, `return`, tipos `integer`/`boolean`, construção de AST e
  **verificação de tipos** via regras semânticas (R1-R8).
- **Conclusão prática**: o formato real da prova tende a ser "pegue um
  exercício de parser que vocês já fizeram e estenda com comandos/variáveis/
  tipos", não um exercício isolado do zero. Isso significa que, além da
  sintaxe pura de flex/bison (exercícios 01-04, já feitos), **vale a pena
  treinar**: uma tabela de símbolos simples em C, comandos de atribuição e
  `print` em bison (lista de comandos, não só uma expressão), e funções
  pré-definidas sobre strings. Isso é mais importante para o formato real
  da prova do que, por exemplo, otimizar a construção de AST (E5) ou
  análise ascendente formal (E3/SLR), que não aparecem nos enunciados de
  prova anteriores.
- **Não temos certeza de que a prova deste semestre repete exatamente esse
  formato** (datas/conteúdo podem diferir), mas é a melhor pista concreta
  que temos, bem mais específica do que só "é estilo E1/E2/E4/E5". Se
  surgir mais informação (outro enunciado, aviso da professora), atualize
  esta seção.

## Como estudamos (acordado com o usuário)

- Exercícios pequenos e isolados por tópico de sintaxe, crescendo em
  complexidade — mas **sem seguir um roteiro rígido**: perguntas e desvios
  do usuário durante o estudo têm prioridade sobre completar a lista.
- **Cada exercício novo deve ser autossuficiente**: o usuário abre um
  chat/agente novo pra cada próximo exercício, então nada pode depender de
  contexto de uma conversa anterior. O que não estiver no `README.md` do
  exercício ou aqui no `AGENTS.md` está perdido para um agente novo.
- Toolchain confirmada disponível neste ambiente: flex 2.7.6, bison 3.8.2,
  gcc, make.
- Resolver dúvidas teóricas conversando, não só lendo PDF — usar os
  materiais de `references/` como apoio quando preciso (ver
  `references/README.md` para o índice comentado de cada arquivo).

## Como criar um novo exercício (checklist para um agente novo)

**O checklist completo e as lições operacionais vivem agora na skill
[`.claude/skills/mata61-prep-repo/SKILL.md`](.claude/skills/mata61-prep-repo/SKILL.md)**
(carregada automaticamente neste repositório porque está em
`.claude/skills/`) — siga "Passo 1 — criar o próximo exercício" e a seção
"Lições operacionais" lá. Não duplique esse conteúdo aqui; se o processo
mudar, atualize a skill, não este arquivo.

Use os templates da skill (`templates/Makefile.flex.template`,
`templates/Makefile.bison.template`, `templates/EXERCISE_README.template.md`)
como ponto de partida para cada novo exercício, em vez de copiar de um
exercício existente.

O que permanece específico deste repositório (e por isso fica aqui, não na
skill): o roadmap concreto na seção "Progresso" abaixo, o "Próximo passo
imediato" no topo, e o cronograma. A skill só sabe o processo genérico —
quem decide o que vem a seguir é este arquivo.

## Progresso

- [x] 2026-11-30 — repositório organizado, `AGENTS.md` criado, pesquisada a
      org `MATA61-20262` no GitHub (repos E1, E2, E4, E5 e o que cada um pede).
- [x] 2026-11-30 — `exercises/01-flex-intro` criado e **resolvido pelo
      usuário** (sintaxe básica de flex: regras, `yytext`, loop com
      `yylex()`).
- [x] 2026-11-30 — `exercises/02-flex-tokens` criado e **resolvido pelo
      usuário** (tokenizador de expressões aritméticas, espelha o
      E1-parte2: códigos de token, números reais, erro léxico).
- [x] 2026-11-30 — `exercises/watch.sh` criado (observa o exercício atual e
      avança automaticamente quando os testes passam, estilo
      `rustlings watch`); ajustado depois para limpar o scrollback do
      terminal a cada rodada, ficar aguardando (em vez de encerrar) quando
      não há mais exercícios, e se auto-reiniciar quando o próprio arquivo
      muda no disco (ver "Lições operacionais").
- [x] 2026-11-30 — `exercises/03-bison-intro` criado e **resolvido pelo
      usuário** (calculadora com bison + flex: `%union`, `%token`,
      `%left`/`%right`, precedência, `$$`/`$1`/`$3`, `yyparse()`).
- [x] 2026-11-30 — usuário anexou `references/prova-anterior-P1-*.md` e
      `references/prova-anterior-P2-*.md` (provas de semestres anteriores);
      roteiro atualizado por causa disso (ver seção "O que a prova
      realmente cobra").
- [x] 2026-11-30 — arquivos de `references/` renomeados para nomes
      autoexplicativos (ver `references/README.md` para o índice).
- [x] 2026-11-30 — `exercises/04-flex-comentarios-strings` criado e
      **resolvido pelo usuário** (identificadores, strings entre aspas com
      o truque `%.*s` de substring, comentários `\\` até o fim da linha
      com regra escrita do zero pelo usuário, incluindo o escaping de
      barra invertida em regex do flex).
- [x] 2026-11-30 — corrigido bug de formatação nos `Makefile` de todos os
      exercícios (ver "Lições operacionais").
- [x] 2026-11-30 — `exercises/05-tabela-simbolos` criado e **resolvido
      pelo usuário** (C puro, sem flex/bison: array `Symbol` nome→valor
      inteiro, busca linear com `strcmp`; `symtab_lookup`/`symtab_set`/
      `symtab_get`). Dois erros comuns de C que vale lembrar se a dúvida
      voltar: (1) `*out_value = x` vs `out_value = x` — sem o `*` você
      sobrescreve o ponteiro em vez do inteiro apontado; (2) comparar o
      retorno de uma busca com `if (lookup_i)` em vez de
      `if (lookup_i != -1)` — `0` (índice válido) é falsy e `-1` (não
      achou) é truthy, então o teste fica invertido pro primeiro símbolo
      inserido.
- [ ] **`exercises/06-bison-comandos`** ← próximo exercício a criar.
      Lista de comandos em bison: comando
      de atribuição (`var = expr;`) e comando `print`, usando a tabela de
      símbolos do exercício anterior.
- [ ] `exercises/07-bison-strings-funcoes` — strings como segundo tipo de
      valor (ao lado de inteiro) nas ações semânticas, e funções
      pré-definidas `concat`/`length`.
- [ ] (se sobrar tempo) Exercício de remoção de recursão à esquerda /
      análise descendente recursiva pura (espelha o E2 "oficial") e/ou
      construção de AST (espelha o E5 "oficial").
- [ ] Revisão teórica: FIRST/FOLLOW, tabela LL(1), ambiguidade,
      associatividade/precedência em bison, análise semântica básica
      (verificação de tipos, regras R1-R8 do `prova-anterior-P2`).
- [ ] Simulado final no estilo "estenda o parser com comandos/variáveis",
      espelhando `prova-anterior-P1-extensao-E2.md`.

## Cronograma sugerido (hoje 2026-11-30 até a prova em 2026-12-02)

- **Hoje (30/11):** sintaxe de flex (exercícios 01-02) + bison básico com
      precedência (03) + comentários/strings no lexer (04) — todos feitos
      — + revisão teórica rápida (tokens, gramáticas, derivação).
- **01/12 (dia inteiro):** o foco por causa do achado das provas
  anteriores — tabela de símbolos, comandos de atribuição/print em bison,
  funções sobre strings (exercícios 05-07). Se sobrar tempo: AST (E5) e
  remoção de recursão à esquerda (E2).
- **01/12 (noite) ou manhã de 02/12:** simulado curto no formato
  "estenda o parser" (igual à prova anterior), revisão dos pontos que
  ainda travarem.

Prazo é apertado (2 dias) para sair do zero em flex/bison e chegar a um nível
"confortável" no formato real da prova — é factível porque o escopo de
sintaxe necessário é pequeno, mas exige prática ativa, não só leitura.
Repetição com exercícios pequenos (ao invés de tentar reproduzir a prova
inteira de cara) é o que torna isso viável no tempo disponível.

## Estrutura

```
compilers/
  AGENTS.md              — este arquivo (fonte de verdade do progresso/roteiro)
  .claude/skills/mata61-prep-repo/ — skill com o checklist/templates genéricos (ver acima)
  .gitignore              — ignora binarios/arquivos .tab.c|.tab.h/lexer.c gerados
  references/
    README.md             — índice comentado de cada arquivo de referência
    cronograma-sigaa.txt   — cronograma do semestre (datas, prova em 02/12)
    github-org-exercicios-url.txt
    prova-anterior-P1-extensao-E2.md
    prova-anterior-P2-compL-semantica.md
    aula*.pdf              — slides das aulas
    livro-thain-*.pdf       — capítulos do livro de Douglas Thain
    livro-levine-flex-bison-2009.pdf
  exercises/
    watch.sh               — observador automático de progresso (ver abaixo)
    .progress               — índice (0-based) do exercício atual p/ watch.sh
    01-flex-intro/          — sintaxe básica de flex [feito]
    02-flex-tokens/         — tokenizador (espelha E1) [feito]
    03-bison-intro/         — calculadora com bison [feito]
    04-flex-comentarios-strings/ — identificadores, strings, comentários [feito]
    05-tabela-simbolos/     — tabela de símbolos em C puro [feito]
    06-bison-comandos/      — (a criar — próximo)
    ...
```

Cada exercício roda com:

```bash
cd exercises/NN-nome
make test
```

Ou, de forma automática (estilo `rustlings watch`), de dentro de
`exercises/`:

```bash
./watch.sh
```

Esse `watch.sh` é uma cópia do template da skill `mata61-prep-repo`
(`.claude/skills/mata61-prep-repo/templates/watch.sh`) — comportamento e
avisos de uso (especialmente sobre não editá-lo enquanto roda) estão
documentados lá, não aqui.
