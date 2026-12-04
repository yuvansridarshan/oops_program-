# Exp 8 - Multithreaded Race

## Program

```java
package sample;

/*
 * Name    : Yuvan Sri Darshan SA
 * Reg No  : 2117250020532
 * Program : Multi-threaded program to simulate a race between two threads
 */

import java.util.Scanner;
import java.util.concurrent.CountDownLatch;
import java.util.concurrent.atomic.AtomicBoolean;

class Runner extends Thread {
	private static final Object LOCK = new Object();
	private final String name;
	private final int delay;
	private final AtomicBoolean winnerFlag;
	private final CountDownLatch startSignal;

	Runner(String name, int delay, AtomicBoolean winnerFlag, CountDownLatch startSignal) {
		this.name = name;
		this.delay = delay;
		this.winnerFlag = winnerFlag;
		this.startSignal = startSignal;
	}

	@Override
	public void run() {
		try {
			if (startSignal != null) {
				startSignal.await();
			}

			for (int i = 1; i <= 10; i++) {
				System.out.println(name + " : " + i);
				if (i < 10) {
					Thread.sleep(delay);
				}
			}

			synchronized (LOCK) {
				System.out.println(name + " Finished!");
				if (winnerFlag.compareAndSet(false, true)) {
					System.out.println(name + " Wins the Race!");
				}
			}
		} catch (InterruptedException e) {
			System.out.println(name + " was interrupted.");
		}
	}
}

public class exp8 {
	public static void main(String[] args) throws InterruptedException {
		Scanner sc = new Scanner(System.in);
		System.out.print("Enter which runner starts first (A / B / Both): ");
		String first = sc.next().trim().toUpperCase();
		System.out.print("Enter Thread.sleep delay of Runner A (ms): ");
		int delayA = sc.nextInt();
		System.out.print("Enter Thread.sleep delay of Runner B (ms): ");
		int delayB = sc.nextInt();

		AtomicBoolean winnerFlag = new AtomicBoolean(false);

		if (first.equals("A")) {
			Runner a = new Runner("Runner A", delayA, winnerFlag, null);
			Runner b = new Runner("Runner B", delayB, winnerFlag, null);
			a.start();
			Thread.sleep(50);
			b.start();
			a.join();
			b.join();
		} else if (first.equals("B")) {
			Runner a = new Runner("Runner A", delayA, winnerFlag, null);
			Runner b = new Runner("Runner B", delayB, winnerFlag, null);
			b.start();
			Thread.sleep(50);
			a.start();
			a.join();
			b.join();
		} else {
			CountDownLatch latch = new CountDownLatch(1);
			Runner a = new Runner("Runner A", delayA, winnerFlag, latch);
			Runner b = new Runner("Runner B", delayB, winnerFlag, latch);
			a.start();
			b.start();
			latch.countDown();
			a.join();
			b.join();
		}

		System.out.println("--- Race Ended ---");
		System.out.println("\nName   : Yuvan Sri Darshan SA");
		System.out.println("Reg No  : 2117250020532");

		sc.close();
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

