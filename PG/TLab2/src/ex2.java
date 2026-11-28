import java.util.Scanner;

public class ex2 {
    public static void main(String[] args) throws Exception {

        Scanner sc = new Scanner(System.in);
        int n1, n2;
        int superior, inferior;

        System.out.println("N1? ");
        n1 = sc.nextInt();

        System.out.println("N2? ");
        n2 = sc.nextInt();

        // Validar qual o maior e menor
        if(n1 < n2){
            superior = n2;
            inferior = n1;
        }
        else{
            superior = n1;
            inferior = n2;
        }


        for(int i = inferior; superior >= i; i++){
            
            int somatorio = 0;

            System.out.print("Somatório até " + i + " = ");
            
            for(int j = 1; j <= i; j++){
                somatorio += j;
                if(j < i) System.out.print(j + "+");
                else System.out.print(j);
            }

            System.out.println(" = " + somatorio);
        }
    }
}
