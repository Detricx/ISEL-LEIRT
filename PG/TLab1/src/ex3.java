import java.util.Scanner;

public class ex3 {
    public static void main(String[] args) throws Exception {
        Scanner sc = new Scanner(System.in);

        System.out.println("Escolha o ano e o mês para avançar: ");
        System.out.println("----------------------------");

        System.out.print("Ano: ");
        int inputAno = sc.nextInt();

        System.out.print("Mês: ");
        int inputMes = sc.nextInt();

        if(inputAno < 1900 || inputMes < 1 || inputMes > 12){
            System.out.println("Valores inválidos");
        }
        else{
            switch (inputMes) {
                case 1:
                case 3:
                case 5:
                case 7:
                case 10:
                case 12:
                    System.out.println("Em " + inputAno + ", o mês " + inputMes + " têm 31 dias");
                    break;

                case 4:
                case 6:
                case 9:
                case 11:
                    System.out.println("Em " + inputAno + ", o mês " + inputMes + " têm 30 dias");
                    break;

                case 2:
                    if(inputAno % 400 == 0){
                        System.out.println("Em " + inputAno + ", o mês " + inputMes + " têm 29 dias");
                    }
                    else if(inputAno % 100 == 0){
                        System.out.println("Em " + inputAno + ", o mês " + inputMes + " têm 28 dias");
                    }
                    else if(inputAno % 4 == 0){
                        System.out.println("Em " + inputAno + ", o mês " + inputMes + " têm 29 dias");
                    }
                    else{
                        System.out.println("Em " + inputAno + ", o mês " + inputMes + " têm 28 dias");
                    }

                default:
                    break;
            }
        }
        

        
    }
}
