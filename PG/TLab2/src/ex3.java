import java.util.Scanner;

public class ex3 {
    public static void main(String[] args) throws Exception {

        Scanner sc = new Scanner(System.in);
        
        System.out.print("Numero? ");
        int numAtual = sc.nextInt();

        int numAlgarismos = 1;
        int somaAlgarismos = 0;
        int maiorAlgarismo = 0;
        int quantiAlgarismosPares = 0;
        int numInvert = 0;

        while(numAtual != 0){
            // Indica a selação a que vamos
            int numSelecionado = numAtual % 10;

            numAtual = numAtual / 10;

            numAlgarismos++;
            somaAlgarismos += numSelecionado;

            if(maiorAlgarismo < numSelecionado) maiorAlgarismo = numSelecionado;

            if(numSelecionado % 2 == 0) quantiAlgarismosPares++;

            // Multiplica o numero menos significativo por 10 e depois adiciona o numero com significado aseguir
            numInvert = (numInvert * 10) + numSelecionado;
        }

        // Sabemos que não é a melhor prática, mas faltava pouco tempo
        System.out.println("Número algarismos: " + (numAlgarismos - 1));
        System.out.println("Soma algarismos: " + somaAlgarismos);
        System.out.println("Maior algarismo: " + maiorAlgarismo);
        System.out.println("Algarismos Pares: " + quantiAlgarismosPares);
        System.out.println("Número invertido: " + numInvert);
    }
}
