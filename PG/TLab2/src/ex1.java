import java.util.Scanner;

public class ex1 {
    public static void main(String[] args) throws Exception {

        Scanner sc = new Scanner(System.in);

        int nrEstacionamento = 0;
        int escolha = 1;
        double totalParquimetro = 0.0;
        double totalTempo = 0.0;
        int superiorHoras = 0;

        while(escolha == 1){
            System.out.println("Escolha a opção que deseja:");    
            System.out.println("1 - Registar Estacionemento");
            System.out.println("0 - Terminar");
            escolha = sc.nextInt();

            switch (escolha) {
                case 0:
                    escolha = 0;
                    break;
                case 1:
                    System.out.println("Período de tempo em minutos no estacionamento: ");
                    int minTempoEstacionamento = sc.nextInt();        
                    double preco = 0.00;

                    if(minTempoEstacionamento <= 30){
                        preco = 0.50;
                    }
                    else if(minTempoEstacionamento >= 31 && minTempoEstacionamento <= 60){
                        preco = 1;
                    }
                    else if(minTempoEstacionamento >= 61 && minTempoEstacionamento <= 120){
                        preco = 2;
                    }
                    else if(minTempoEstacionamento > 120){
                        preco = 3.5;
                        superiorHoras++;
                    }
                
                    nrEstacionamento++;
                    totalParquimetro = totalParquimetro + preco;
                    totalTempo += minTempoEstacionamento;

                break;
            
                default:
                    break;
            }
        }        

        double duracaoMedia = totalTempo / nrEstacionamento;

        System.out.println("Número de estacionamentos: " + nrEstacionamento);
        System.out.println("Total recebido: " + totalParquimetro);
        System.out.println("Duração média: " + duracaoMedia);
        System.out.println("Estacionamento superiores a 2 horas: " + superiorHoras);
    }
}
