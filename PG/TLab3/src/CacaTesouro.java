import java.util.Scanner;

public class CacaTesouro {

    /* Configuração do jogo
        if(DEBUG) => tabuleiro sempre igual e visibilidade de todas as peças
        else => tabuleiro definido pelo utilizador a cada execução sem revelar armadilhas/tesouros
    */

    static final boolean DEBUG = true;
    static final boolean CLEAN = true;
    static final long SEMENTE_FIXA = 12345L;

    // Dimensões do tabuleiro
    static final int LINHAS = 10;
    static final int COLUNAS = 12;

    // Quantidade de cada tipo de peça a colocar no tabuleiro
    static final int NUM_OBSTACULOS = 7;
    static final int NUM_TESOUROS = 5;
    static final int NUM_ARMADILHAS = 4;

    // Condições de jogabilidade
    static final int PONTOS_TESOURO = 20;
    static final int PONTOS_ARMADILHA = -10;
    static final int MAX_JOGADAS = 100;

    // Caracteres de representação
    static final char PAREDE = '#';
    static final char TESOURO = 'T';
    static final char ARMADILHA = 'A';
    static final char SAIDA = 'S';
    static final char JOGADOR = 'J';
    static final char VAZIO = ' ';

    // Teclas de movimento
    static final char TECLA_CIMA = 'Q';
    static final char TECLA_BAIXO = 'A';
    static final char TECLA_ESQUERDA = 'N';
    static final char TECLA_DIREITA = 'M';

    // Valor especial devolvido quando o utilizador escreve algo que não é uma tecla válida
    static final char TECLA_INVALIDA = '?';
    static final char TECLA_EXIT = 'X';

    public static void main(String[] args) {
        
        Scanner sc = new Scanner(System.in);

        char[][] tabuleiro = new char[LINHAS][COLUNAS];
        boolean[][] revelado = new boolean[LINHAS][COLUNAS]; // começa tudo a false

        // O gerador de números aleatórios guarda o seu "estado" num array de 1 posição.
        // Usamos um array porque os métodos conseguem alterar o conteúdo de um array
        // recebido por parâmetro (com um simples long isso não era possível).
        long[] gerador = new long[1];

        // Debug, semente fixa, caso contrario, semente aleatória
        if (DEBUG) gerador[0] = SEMENTE_FIXA;
        else gerador[0] = System.currentTimeMillis(); 

        gerarTabuleiro(tabuleiro, gerador);

        // Posição inicial do jogador
        int[] jogador = new int[2];
        jogador[0] = 2;
        jogador[1] = 2;

        // Estatísticas da partida
        int pontos = 0;
        int jogadas = 0;
        int choques = 0;
        int tesourosApanhados = 0;
        String percurso = "";
        String mensagemFinal = "";
        boolean terminou = false;

        System.out.println("Q = cima | A = baixo | N = esquerda | M = direita | X = sair");
        System.out.println("Tesouro: +" + PONTOS_TESOURO + " pontos | Armadilha: " + PONTOS_ARMADILHA + " pontos");

        while (!terminou) {

            System.out.println("Pontos: " + pontos + " | Jogadas: " + jogadas + " | Tesouros: " + tesourosApanhados + "/" + NUM_TESOUROS);
            desenharTabuleiro(tabuleiro, revelado, jogador, DEBUG);

            // Ler o movimento do jogador e validar a tecla
            char tecla = lerMovimento(sc);

            // Extra (Não obrigatório)
            if (CLEAN) {
                // Limpar o ecrã (funciona no Windows, Linux e Mac)
                System.out.print("\033[H\033[2J");
                System.out.flush();
            }

            if (tecla == TECLA_INVALIDA) {
                // Tecla inválida não conta como jogada
                System.out.println("Tecla inválida.");
            } 
            else if (tecla == TECLA_EXIT) {
                mensagemFinal = "Desistiu...";
                terminou = true;
            } 
            else {
                jogadas++;
                percurso += tecla;

                // Mexer no array para onde o jogador quer ir (-1 para trás, +1 para frente, 0 para não mexer)
                int novaLinha = jogador[0] + deslocamentoLinha(tecla);
                int novaColuna = jogador[1] + deslocamentoColuna(tecla);
                char peca = tabuleiro[novaLinha][novaColuna];

                // Bate numa parede? Se sim, não se mexe e conta como choque
                if (peca == PAREDE) {
                    choques++;
                    System.out.println("Obstáculo!");
                } 
                else {
                    // Move o jogador para a nova posição
                    jogador[0] = novaLinha;
                    jogador[1] = novaColuna;

                    // Pontos ganhos/perdidos nesta posição (0 se for vazia ou saída)
                    pontos += pontosDaPosicao(peca);

                    if (peca == TESOURO) {
                        // Atualizamos o tabuleiro para que o tesouro desapareça 
                        tabuleiro[novaLinha][novaColuna] = VAZIO; 
                        System.out.println("Encontrou um tesouro! +" + PONTOS_TESOURO);
                        tesourosApanhados++;
                    } 
                    else if (peca == ARMADILHA) {
                        // Atualizamos o tabuleiro para que a armadilha desapareça e marcamos como revelada
                        revelado[novaLinha][novaColuna] = true; 
                        System.out.println("Pisou uma armadilha! " + PONTOS_ARMADILHA);
                    } 
                    else if (peca == SAIDA) {
                        mensagemFinal = "Chegou à saída!";
                        terminou = true;
                    }
                }

                // Validar jogadas máximas
                if (!terminou && jogadas >= MAX_JOGADAS) {
                    mensagemFinal = "Limite de jogadas atingido.";
                    terminou = true;
                }
            }
        }

        // Fim do jogo: tabuleiro final e pontuação
        desenharTabuleiro(tabuleiro, revelado, jogador, DEBUG);

        // Mensagem de conclusão da partida
        System.out.println(mensagemFinal);
        System.out.println("--- Resumo ---");
        System.out.println("Pontos: " + pontos);
        System.out.println("Jogadas: " + jogadas);
        System.out.println("Choques: " + choques);
        System.out.println("Tesouros: " + tesourosApanhados + "/" + NUM_TESOUROS);
        System.out.println("Percurso: " + percurso);
        sc.close();
    }

    // Devolve um número inteiro "aleatório" entre 0 e limite-1.
    static int proximoAleatorio(long[] estado, int limite) {     
        // Provocar uma nova aleatoriedade no estado
         estado[0] = estado[0] * 48271L % 2147483647L;
        return (int) (estado[0] % limite);
    }

    // Criação do tabuleiro e colocação das peças
    static void gerarTabuleiro(char[][] tabuleiro, long[] gerador) {
        
        // Percorre todas as posições do tabuleiro e coloca paredes no contorno e espaços vazios no interior
        for (int linha = 0; linha < LINHAS; linha++) {
            for (int coluna = 0; coluna < COLUNAS; coluna++) {
                boolean noContorno = linha == 0 || linha == LINHAS - 1 || coluna == 0 || coluna == COLUNAS - 1;
                if (noContorno) tabuleiro[linha][coluna] = PAREDE;
                else tabuleiro[linha][coluna] = VAZIO;
            }
        }

        // Inserção da posição da saída
        tabuleiro[5][0] = SAIDA;

        // Inserção de obstáculos, tesouros e armadilhas em posições aleatórias do interior
        colocarPecas(tabuleiro, gerador, PAREDE, NUM_OBSTACULOS);
        colocarPecas(tabuleiro, gerador, TESOURO, NUM_TESOUROS);
        colocarPecas(tabuleiro, gerador, ARMADILHA, NUM_ARMADILHAS);
    }

    // Coloca peças em posições aleatórias do tabuleiro respeitando as regras do jogo
    static void colocarPecas(char[][] tabuleiro, long[] gerador, char peca, int quantidade) {
        
        // Contador de peças colocadas
        int colocadas = 0;
        
        while (colocadas < quantidade) {
            
            // Obter linha e coluna aleatórias no interior do tabuleiro
            int linha = 1 + proximoAleatorio(gerador, LINHAS - 2);
            int coluna = 1 + proximoAleatorio(gerador, COLUNAS - 2);

            if (tabuleiro[linha][coluna] == VAZIO && !estaReservada(linha, coluna)) {
                
                // Inserimos a peça na posição sorteada
                tabuleiro[linha][coluna] = peca;
                colocadas++;
            }
        }
    }

    // Diz se a posição está reservada
    static boolean estaReservada(int linha, int coluna) {
        // O corredor vertical à esquerda do tabuleiro
        boolean noCorredor = coluna == 1 && linha >= 2 && linha <= 5;
        boolean posicaoJogador = linha == 2 && coluna == 2;
        return posicaoJogador || noCorredor;
    }

    // Desenha o tabuleiro no terminal
    static void desenharTabuleiro(char[][] tabuleiro, boolean[][] revelado, int[] jogador, boolean mostrarTudo) {
        for (int linha = 0; linha < LINHAS; linha++) {
            // Construido linha a linha como uma String
            String texto = "";
            for (int coluna = 0; coluna < COLUNAS; coluna++) {
                char simbolo = tabuleiro[linha][coluna];

                // Escreve o jogador na posição atual
                if (linha == jogador[0] && coluna == jogador[1]) {
                    simbolo = JOGADOR;
                } 
                // Mostra o tesouro ou armadilha apenas se estiver revelado ou se estivermos em modo DEBUG
                else if (simbolo == TESOURO || simbolo == ARMADILHA) {
                    if (!mostrarTudo && !revelado[linha][coluna]) {
                        simbolo = VAZIO;
                    }
                }

                // Junta o carácter ao fim da linha
                texto += simbolo; 
            }
            System.out.println(texto);
        }
    }

    // Pede uma tecla ao utilizador e devolve-a em maiúscula
    static char lerMovimento(Scanner teclado) {
        System.out.print("Movimento (Q/A/N/M, X para sair)? ");
        System.out.print("Movimento (" + TECLA_CIMA + "/" + TECLA_BAIXO + "/" + TECLA_ESQUERDA + "/" + TECLA_DIREITA + " ou " + TECLA_EXIT + " para sair)? ");

        String resposta = teclado.nextLine().trim();

        // Validar mensagem vazia
        if (resposta.length() != 1) {
            return TECLA_INVALIDA;
        }

        char tecla = paraMaiuscula(resposta.charAt(0));
        switch (tecla) {
            case TECLA_CIMA:
            case TECLA_BAIXO:
            case TECLA_ESQUERDA:
            case TECLA_DIREITA:
            case TECLA_EXIT:
                return tecla;
            default:
                return TECLA_INVALIDA;
        }
    }

    // Coverte para maiúscula
    static char paraMaiuscula(char letra) {
        if (letra >= 'a' && letra <= 'z') {
            return (char) (letra - 32);
        }
        return letra;
    }

    // Quanto muda a LINHA com cada tecla
    static int deslocamentoLinha(char tecla) {
        switch (tecla) {
            case TECLA_CIMA:
                // A tecla "cima" diminui a linha (vai para cima)
                return -1;
            case TECLA_BAIXO:
                // A tecla "baixo" aumenta a linha (vai para baixo)
                return 1;
            default:
                return 0;
        }
    }

    // Quanto muda a COLUNA com cada tecla
    static int deslocamentoColuna(char tecla) {
        switch (tecla) {
            case TECLA_ESQUERDA:
                // A tecla "esquerda" diminui a coluna (vai para a esquerda)
                return -1;
            case TECLA_DIREITA:
                // A tecla "direita" aumenta a coluna (vai para a direita)
                return 1;
            default:
                return 0;
        }
    }

    // Devolve os pontos ganhos/perdidos numa posição do tabuleiro
    static int pontosDaPosicao(char peca) {
        switch (peca) {
            case TESOURO:
                return PONTOS_TESOURO;
            case ARMADILHA:
                return PONTOS_ARMADILHA;
            default:
                return 0;
        }
    }
}