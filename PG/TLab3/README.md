# TLab3 — Jogo da Caça ao Tesouro

## Descrição

Este projeto implementa em Java um jogo interativo de caça ao tesouro no terminal. O jogador percorre um tabuleiro de 10 linhas por 12 colunas, recolhe tesouros, evita armadilhas e tenta chegar à saída antes de atingir o limite de jogadas.

O enunciado detalhado está disponível em `Enunciado.pdf`.

## Objetivo do jogo

Começando na posição `(2, 2)`, o jogador tenta sair pela posição `S`, situada na linha 5 e coluna 0, acumulando o máximo de pontos possível.

- Cada tesouro vale `+20` pontos e é removido depois de recolhido.
- Cada armadilha vale `-10` pontos e permanece no tabuleiro depois de ser pisada.
- Obstáculos e paredes bloqueiam o movimento e contam como choque.
- Tesouros e armadilhas estão escondidos até serem pisados.
- O jogo termina ao chegar à saída, ao escrever `X` ou ao atingir 100 jogadas.

## Movimentos

| Tecla | Ação |
|---|---|
| `Q` | Mover para cima |
| `A` | Mover para baixo |
| `N` | Mover para a esquerda |
| `M` | Mover para a direita |
| `X` | Sair do jogo |

A entrada é aceite em maiúsculas ou minúsculas. Outros valores são considerados inválidos e não contam como jogada.

## Organização do código

A classe `CacaTesouro` está dividida em métodos estáticos com responsabilidades distintas:

- `gerarTabuleiro` e `colocarPecas` — criam o tabuleiro e distribuem obstáculos, tesouros e armadilhas.
- `desenharTabuleiro` — apresenta o jogador e o estado visível do tabuleiro.
- `lerMovimento`, `paraMaiuscula` — lê e valida a tecla introduzida.
- `deslocamentoLinha` e `deslocamentoColuna` — convertem uma tecla numa posição nova.
- `pontosDaPosicao` — devolve a pontuação associada à peça encontrada.

Os parâmetros fixos do jogo, como dimensões, quantidade de peças, pontuações e limite de jogadas, estão definidos como constantes no início da classe.

## Modo de depuração

A constante `DEBUG` está definida como `true`. Neste modo:

- A posição das peças é gerada com uma semente fixa, tornando os testes reproduzíveis.
- Tesouros e armadilhas ficam visíveis no tabuleiro.

Alterar `DEBUG` para `false` ativa a geração baseada no tempo e esconde as peças até serem reveladas pelo jogador.

## Estrutura

- `src/CacaTesouro.java` — implementação do jogo.
- `bin/CacaTesouro.class` — ficheiro compilado.
- `Enunciado.pdf` — enunciado completo do trabalho prático.
- `.vscode/settings.json` — configuração do projeto Java para o VS Code.

## Como executar

A partir da raiz do projeto:

```bash
javac -d bin src/CacaTesouro.java
java -cp bin CacaTesouro
```

No fim da partida são apresentados o tabuleiro final e um resumo com pontos, jogadas, choques, tesouros recolhidos e percurso realizado.
