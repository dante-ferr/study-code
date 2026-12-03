# Insight sobre o formato da prova (MATA61, observado em semestres anteriores)

> Isto é um resumo, em palavras próprias, do que foi observado ao comparar
> dois enunciados de prova de semestres anteriores da mesma professora com
> os exercícios "oficiais" da disciplina (org GitHub `MATA61-20262`:
> E1 = léxico, E2 = parser descendente de expressões, E4 = bison na
> prática, E5 = construção de AST). **Não é garantia de que a prova do seu
> semestre segue o mesmo formato** — é só a melhor pista concreta
> disponível até agora. Se você tiver acesso às provas antigas originais
> ou a algum aviso da professora, confirme/ajuste a partir delas, não só
> deste resumo.

## O que foi observado

- A prova "P1" de um semestre anterior não pedia pra resolver um
  exercício oficial isolado — ela pedia para **estender o parser de
  expressões (E2)** adicionando, numa única gramática/linguagem de
  brinquedo: comentários de uma linha, strings entre aspas duplas,
  variáveis, comando de atribuição, comando `print` (para strings e
  inteiros), e duas funções pré-definidas sobre strings (concatenação e
  comprimento). Ou seja: não é "parsear uma expressão e dizer se tem
  erro", é **ler um programa pequeno com múltiplos comandos** sobre uma
  linguagem com pelo menos dois tipos e variáveis guardadas numa espécie
  de tabela de símbolos.
- A prova "P2" (mais avançada) era sobre uma linguagem de brinquedo com
  `if`/`while`/`return`, tipos `integer`/`boolean`, construção de AST e
  verificação de tipos via regras semânticas numeradas.

## Conclusão prática

O formato real da prova tende a ser **"pegue um exercício de parser que
vocês já fizeram e estenda com comandos/variáveis/tipos"**, não um
exercício isolado do zero. Isso sugere priorizar, além da sintaxe pura de
flex/bison:

1. Uma tabela de símbolos simples em C (nome → valor, ou nome → tipo +
   valor).
2. Comandos de atribuição e `print` em bison — ou seja, uma gramática que
   aceita uma **lista de comandos**, não só uma única expressão.
3. Pelo menos duas "coisas" diferentes fluindo pelas ações semânticas
   (ex: inteiro e string), e funções pré-definidas simples sobre elas.

Isso tende a valer mais, pro formato real de prova, do que otimizar coisas
como construção de AST (E5) ou análise ascendente formal (E3/SLR), que não
apareceram nos enunciados de prova observados — mas vale revisar o
material da disciplina do seu semestre pra confirmar se isso ainda é
verdade.
