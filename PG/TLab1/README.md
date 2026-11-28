# TLab1 — Introdução à programação em Java

## Descrição

Este projeto contém três exercícios de consola desenvolvidos em Java no âmbito do primeiro trabalho prático de Fundamentos de Programação. Os programas utilizam entrada pelo teclado, condições e instruções `switch` para resolver exercícios simples de faturação, calendários e validação de dados.

O enunciado detalhado está disponível em `Enunciado.pdf`.

## Exercícios

### `ex1.java` — Fatura de eletricidade

Pede o consumo mensal em kWh e calcula o valor a pagar segundo uma tarifa progressiva:

| Consumo | Preço por kWh |
|---|---:|
| Até 150 kWh | 0,14 € |
| Entre 151 e 300 kWh | 0,19 € |
| Acima de 300 kWh | 0,24 € |

Cada parte do consumo é faturada no respetivo escalão. Por exemplo, 380 kWh correspondem a 150 kWh a 0,14 €, 150 kWh a 0,19 € e 80 kWh a 0,24 €.

### `ex2.java` — Dias de um mês

Pede um ano e um número de mês de 1 a 12. Utiliza uma instrução `switch` para determinar se o mês tem 28, 29, 30 ou 31 dias.

A validação considera anos inferiores a 1900 e meses fora do intervalo 1–12 como inválidos. Para fevereiro, o programa aplica a regra dos anos bissextos: divisíveis por 400, ou divisíveis por 4 mas não por 100.

### `ex3.java` — Registo de estacionamentos

Implementa um pequeno ciclo interativo para registar vários períodos de estacionamento. Para cada estacionamento são pedidos os minutos ocupados e aplicado um preço por faixa:

- Até 30 minutos: 0,50 €
- 31 a 60 minutos: 1,00 €
- 61 a 120 minutos: 2,00 €
- Mais de 120 minutos: 3,50 €

No fim, apresenta o número de estacionamentos, o total recebido, a duração média e o número de períodos superiores a duas horas.

## Estrutura

- `src/` — código-fonte Java dos exercícios.
- `bin/` — ficheiros `.class` gerados pela compilação.
- `Enunciado.pdf` — enunciado do trabalho prático.
- `.vscode/settings.json` — configuração do projeto Java para o VS Code.

## Como executar

A partir da raiz do projeto, cada exercício pode ser compilado e executado separadamente:

```bash
javac -d bin src/ex1.java
java -cp bin ex1
```

Substitua `ex1` por `ex2` ou `ex3` para executar os outros exercícios.
