import java.util.Scanner;

public class ex2 {
    public static void main(String[] args) throws Exception {
        Scanner sc = new Scanner(System.in);

        System.out.println("Escolha o bilhete pretendido");
        System.out.println("----------------------------");
        System.out.println("(1) - Simples");
        System.out.println("(2) - Diário");
        System.out.println("(3) - Fim-de-semana");
        int tipoBilhete = sc.nextInt();

        if(tipoBilhete >= 1 && tipoBilhete <= 3){
            
            System.out.println("Por favor, indique a sua idade: ");
            int idade = sc.nextInt();
            
            double valorBilhete = 0.0;
            double desconto = 1.0;

            if(idade >= 0 && idade <= 110){
                
                //Crianças com menos de 5 anos não pagam
                if(idade >= 5){
                    // Validação de desconto
                    if(idade >= 5 && idade <= 18) desconto = 0.6; // Desconto de 40%
                    else if(idade >= 67) desconto = 0.5;          // Desconto de 50%

                    if(tipoBilhete == 1) valorBilhete = 1.8 * desconto;
                    else if(tipoBilhete == 2) valorBilhete = 7.0 * desconto;
                    else if(tipoBilhete == 3) valorBilhete = 12.0 * desconto;  
                }
        
                System.out.println("Total de valor a pagar: " + String.format("%.2f", valorBilhete));
            }
            else{
                System.out.println("Selecionou uma idade inválida");
            }
        }
        else{
            System.out.println("Selecionou uma opção inválida");
        }
    }
}
