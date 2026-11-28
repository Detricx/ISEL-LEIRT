import java.util.Scanner;

public class ex1 {
    public static void main(String[] args) throws Exception {
        Scanner sc = new Scanner(System.in);

        System.out.println("Qual foi o seu consumo mensal?");
        double input = sc.nextDouble();
        
        double valorTotal;
        double escalaoRestante;

        if(input <= 150){
            valorTotal = input * 0.14;
        }
        else if(input <= 300){
            escalaoRestante = input - 150;
            
            // 21 = Valor 150kWh * 0.14€
            valorTotal = 21 + escalaoRestante * 0.19;
        }
        else{
            escalaoRestante = input - 300;
            // 49.5 = (150kWh * 0.14€) + (300kWh * 0.19€)
            valorTotal = 49.5 + escalaoRestante * 0.24; 
        }

        System.out.println("Terá de pagar: " + valorTotal + "$");
    }
}
