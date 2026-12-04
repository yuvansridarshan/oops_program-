package task;

import java.util.InputMismatchException;
import java.util.Scanner;

// Yuvan Sri Darshan SA
// 2117250020532

public class exp7 {
	public static void main(String[] args) {
		Scanner sc = new Scanner(System.in);
		System.out.println("Yuvan Sri Darshan SA");
		System.out.println("2117250020532");

		try {
			System.out.print("Enter two numbers: ");
			int a = sc.nextInt();
			int b = sc.nextInt();

			if (b == 0) {
				System.out.println("Cannot divide by zero");
			} else {
				System.out.println("Quotient = " + (a / b));
			}

		} catch (ArithmeticException e) {
			System.out.println("Error: Division by zero is not allowed.");
		} catch (InputMismatchException e) {
			System.out.println("Invalid Input");
		} finally {
			System.out.println("Program execution completed");
		}

		sc.close();
	}
}
