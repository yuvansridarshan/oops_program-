// Yuvan Sri Darshan SA
// 2117250020532

package expjava;

import java.util.Scanner;

public class exp3 {
	static int calls = 0;

	public static void main(String[] args) {
		Scanner sc = new Scanner(System.in);
		System.out.print("Enter the number of terms: ");
		int n = sc.nextInt();

		if (n <= 0) {
			System.out.println("Invalid input");
			sc.close();
			return;
		}

		for (int i = 0; i < n; i++) {
			System.out.print(fib(i) + " ");
		}
		System.out.println();

		System.out.println("Fibonacci value = " + fib(n));
		calls = 0;
		fib(n);
		System.out.println("Function Calls = " + calls);

		System.out.println("===================================");
		System.out.println("Yuvan Sri Darshan SA");
		System.out.println("2117250020532");
		System.out.println("===================================");
		sc.close();
	}

	static int fib(int n) {
		calls++;
		if (n <= 1) {
			return n;
		}
		return fib(n - 1) + fib(n - 2);
	}
}
