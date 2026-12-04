package expjava;

import java.util.Scanner;

public class expone {

	public static void main(String[] args) {
		/* Name: Yuvan Sri Darshan SA
		 * Register Number: 2117250020532 */
		Scanner a = new Scanner(System.in);
		System.out.print("Enter the number:");
		int b = a.nextInt();
		int sum = 0;
		if (b > 0) {
			for (int i = 1; i < b + 1; i++) {
				sum = sum + i;
			}
			System.out.println("Sum from 1 is " + b + " is :" + sum);
		} else {
			System.out.println("Input cannot be negative");
		}
		System.out.println("==========================");
		System.out.println("Name : Yuvan Sri Darshan SA");
		System.out.println("Register number:2117250020532");
		System.out.println("==========================");
		a.close();
	}
}
