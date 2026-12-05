import java.util.Scanner;

public class TextToBinary{

	public static void main(String[] args){

		Scanner input = new Scanner(System.in);

		System.out.print("Enter Your text : ");

		String text = input.nextLine();

		System.out.println("Binary Output:");


		for(int i = 0; i < text.length() ; i++){

		int character = text.charAt(i);


		String binary = Integer.toBinaryString(character);

		System.out.println(binary);


		}
	   //It is not necessary but its ok
	   input.close();

	}


}
