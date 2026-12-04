# Exp 1 - Sum of Numbers from 1 to N

## Program

```java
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
```

## Output

### Output 1

![Output 1](output/1.png)

### Output 2

![Output 2](output/2.png)

### Output 3

![Output 3](output/3.png)

### Output 4

![Output 4](output/4.png)

### Output 5

![Output 5](output/5.png)

### Output 6

![Output 6](output/6.png)

### Output 7

![Output 7](output/7.png)

### Output 8

![Output 8](output/8.png)

### Output 9

![Output 9](output/9.png)

### Output 10

![Output 10](output/10.png)

