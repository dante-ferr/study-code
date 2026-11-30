---
name: mata61-prep-repo
description: Monta um repositório de estudo estilo rustlings para a disciplina MATA61 (Compiladores) — exercícios pequenos e progressivos de flex/bison, cada um isolado e autossuficiente, com watch automático e um AGENTS.md que funciona como fonte de verdade entre conversas. Use quando o usuário quiser criar (ou continuar) um repositório para estudar/praticar sintaxe de flex e bison para a prova de MATA61, ou pedir para criar o "próximo exercício" de um repositório assim.
---

# mata61-prep-repo

## O que esta skill faz

Monta (ou continua) um repositório de exercícios de flex/bison no estilo
[rustlings](https://github.com/rust-lang/rustlings): exercícios pequenos,
numerados, cada um compilando/rodando contra testes automáticos em
`tests/*.in` / `tests/*.ora`, com um script `watch.sh` que avança
automaticamente quando os testes passam, e um `AGENTS.md` na raiz que serve
de fonte de verdade persistente (progresso, roteiro, lições aprendidas) —
porque cada exercício deve ser resolvido numa conversa/agente nova, sem
memória da conversa anterior.

Esta skill empacota o **framework** (templates, checklist, script de
watch) e o que foi aprendido montando um repositório assim para MATA61.
Ela **não** inclui os exercícios já resolvidos de outro repositório nem os
enunciados de prova originais (direitos são do curso/professora) — o
conteúdo específico de cada exercício precisa ser montado a partir do
material da disciplina de quem for usar.

## Passo 0 — primeira vez: criar o repositório do zero

Se ainda não existe um repositório assim, faça perguntas objetivas ao
usuário antes de criar qualquer arquivo (não assuma):

1. Qual é a data da prova e quanto tempo há disponível até ela?
2. O usuário já tem experiência prévia com flex/bison, ou está começando
   do zero? (isso define o ponto de partida do roteiro)
3. Há algum material da disciplina disponível (slides, enunciados de
   exercícios oficiais do curso, provas antigas, avisos da professora)?
   Peça para anexar o que houver — isso é o que mais melhora a qualidade
   do roteiro de exercícios (ver `references/exam-format-insight.md` nesta
   skill para um ponto de partida sobre o formato observado em provas
   anteriores da mesma disciplina/professora — mas trate como hipótese a
   confirmar, não como garantia).
4. flex, bison, gcc e make já estão instalados no ambiente? (`flex
   --version`, `bison --version`)

Com as respostas, monte a estrutura:

```bash
mkdir -p NOME-DO-REPO/exercises
mkdir -p NOME-DO-REPO/references
cp templates/watch.sh NOME-DO-REPO/exercises/watch.sh
chmod +x NOME-DO-REPO/exercises/watch.sh
```

Copie `templates/AGENTS.md.template` para `NOME-DO-REPO/AGENTS.md` e
preencha cada `{{...}}` com as respostas do usuário e com um roteiro de
exercícios inicial (comece sempre pelo mais básico: regras de flex,
`yytext`, loop com `yylex()` — só depois bison com precedência, depois
tópicos mais específicos ao que a prova cobrar). Defina a seção "Próximo
passo imediato" apontando para o primeiro exercício a criar.

Depois, siga o Passo 1 para criar esse primeiro exercício.

## Passo 1 — criar o próximo exercício

Isto é o fluxo mais comum: o usuário já tem o repositório e pede para
"criar o próximo exercício". **Leia o `AGENTS.md` do repositório do
usuário primeiro** — ele é a fonte de verdade de onde o roteiro está
(seções "Próximo passo imediato" e "Progresso"). Não presuma o escopo do
próximo exercício sem olhar lá.

Com o escopo decidido, siga exatamente este checklist (também documentado
dentro de `templates/AGENTS.md.template`, seção "Como criar um novo
exercício" — copie esse template para o `AGENTS.md` do usuário na primeira
vez que esta skill for usada nesse repositório, se ainda não tiver essa
seção):

1. `mkdir -p exercises/NN-nome/tests`.
2. **Monte a solução completa num diretório de rascunho primeiro** (fora
   do repositório, ex: num scratchpad), compile e rode para confirmar o
   comportamento exato esperado (saída de `printf`, comportamento de
   regras ambíguas do flex, etc.) **antes** de escrever os `.ora`.
3. Escreva o `README.md` do exercício a partir de
   `templates/EXERCISE_README.template.md`: objetivo, convenções,
   explicação dos conceitos novos com exemplos, lista de TODOs com dicas
   (sem dar a resposta pronta).
4. Escreva o skeleton `.l`/`.y` com `/* TODO N: ... */` nas lacunas:
   - Lacuna simples → dê a regex pronta, deixe só a ação em branco.
   - Lacuna aberta (praticar escrever a regra toda) → use uma **linha
     indentada** (espaço/tab no início) como placeholder dentro da seção
     de regras do flex. Uma linha de comentário **não indentada** dentro
     de `%%...%%` quebra a compilação do flex (é interpretada como
     tentativa de regra).
   - O skeleton deve compilar com os TODOs vazios sempre que possível.
5. Copie `templates/Makefile.flex.template` (exercício só de flex) ou
   `templates/Makefile.bison.template` (flex + bison) para
   `exercises/NN-nome/Makefile`, substituindo `BINARIO` pelo nome real do
   binário e os nomes de arquivo `.l`/`.y` se forem diferentes. **Não
   remova o `echo` extra depois do `cat $$expected`** no bloco de FAIL —
   os `.ora` não têm newline final de propósito, e sem esse `echo` a linha
   "esperado" cola com a linha "obtido" no terminal.
6. Escreva os `.in`/`.ora` em `tests/` usando a saída real confirmada no
   passo 2.
7. **Valide o skeleton** (TODOs vazios) com `make test` dentro do
   diretório do exercício: deve compilar (quando possível) e falhar de
   forma previsível.
8. Aponte o `watch.sh`: `echo N > exercises/.progress`, onde `N` é o
   índice 0-based do novo exercício na lista ordenada de diretórios com
   `Makefile`.
9. Atualize o `AGENTS.md` do usuário: marque o exercício anterior como
   resolvido (se for o caso), adicione a entrada do novo exercício em
   "Progresso", e atualize "Próximo passo imediato".
10. **Não dê commit** a menos que o usuário peça explicitamente.

## Lições operacionais (aplique sempre)

- **Nunca edite `exercises/watch.sh` em um repositório enquanto ele pode
  estar rodando.** Bash lê um script interpretado aos poucos, direto do
  disco; editar o arquivo com o processo ativo pode corromper a execução
  (e até o terminal). O `watch.sh` empacotado aqui já se auto-detecta e se
  auto-reinicia (via `exec`) quando o próprio conteúdo muda no disco — não
  precisa avisar o usuário para reiniciar manualmente.
- **`.ora` sem newline final + `cat` no Makefile**: sempre mantenha o
  `echo` extra depois do `cat $$expected` no bloco de erro (já está nos
  templates — não remova ao adaptar).
- **Monte e teste a solução antes de escrever os `.ora`**: evita gerar
  gabarito errado por supor comportamento do flex/bison sem testar.
- **Cada exercício deve ser autossuficiente**: nada pode depender de
  contexto de uma conversa anterior — o que não estiver no `README.md` do
  exercício ou no `AGENTS.md` do repositório está perdido para um agente
  novo.

## Arquivos desta skill

```
SKILL.md                                  — este arquivo
templates/
  watch.sh                                — script de watch genérico, pronto para copiar
  Makefile.flex.template                  — Makefile para exercício só de flex
  Makefile.bison.template                 — Makefile para exercício flex+bison
  AGENTS.md.template                      — esqueleto do AGENTS.md do repositório, com {{placeholders}}
  EXERCISE_README.template.md             — esqueleto do README.md de cada exercício
references/
  exam-format-insight.md                  — resumo (em palavras próprias) do formato de prova observado
                                             em provas anteriores da mesma disciplina/professora — hipótese
                                             a confirmar com o material do semestre atual, não garantia
```
