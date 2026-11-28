# TLab2 — Ciclos e manipulação de números em Java

## Descrição

Este projeto reúne três exercícios que exploram estruturas de repetição, processamento de entradas e operações sobre números inteiros em Java. Os programas são executados no terminal e usam `Scanner` para ler dados introduzidos pelo utilizador.

## Exercícios

### `ex1.java` — Preço de título de transporte

Pede o tipo de bilhete pretendido e a idade do passageiro:

- Bilhete simples: 1,80 €
- Bilhete diário: 7,00 €
- Bilhete fim de semana: 12,00 €

Apenas crianças com pelo menos 5 anos pagam bilhete. Passageiros dos 5 aos 18 anos beneficiam de 40% de desconto e passageiros com 67 anos ou mais beneficiam de 50%. O programa também informa quando o tipo de bilhete ou a idade são inválidos.

### `ex2.java` — Somatórios entre dois números

Lê dois números inteiros e identifica automaticamente o menor e o maior. Em seguida, apresenta o somatório de `1` até a cada inteiro compreendido entre esses dois valores.

O resultado é mostrado também na forma expandida, por exemplo `Somatório até 4 = 1+2+3+4 = 10`.

### `ex3.java` — Análise dos algarismos de um número

Lê um número inteiro e processa os seus algarismos um a um através de operações aritméticas. No final apresenta:

- Número de algarismos;
- Soma dos algarismos;
- Maior algarismo;
- Quantidade de algarismos pares;
- Número com os algarismos invertidos.

## Estrutura

- `src/` — código-fonte Java dos exercícios.
- `bin/` — ficheiros `.class` gerados pela compilação.
- `.vscode/settings.json` — configuração do projeto Java para o VS Code.

## Como executar

A partir da raiz do projeto:

```bash
javac -d bin src/ex1.java
java -cp bin ex1
```

Substitua `ex1` por `ex2` ou `ex3` para executar os outros exercícios.
