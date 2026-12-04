# Exp 12 - Multithreaded Server using Java RMI

## Program

### TaskService.java

```java
// Yuvan Sri Darshan SA
// 2117250020532

import java.rmi.*;

public interface TaskService extends Remote {
	String executeTask(String clientId, int duration) throws RemoteException;
}
```

### Server.java

```java
// Yuvan Sri Darshan SA
// 2117250020532

import java.rmi.*;
import java.rmi.registry.*;
import java.rmi.server.*;

class TaskServiceImpl extends UnicastRemoteObject implements TaskService {
	static int count = 0;

	TaskServiceImpl() throws RemoteException { super(); }

	public String executeTask(String clientId, int duration) throws RemoteException {
		int id;
		synchronized (TaskServiceImpl.class) { id = ++count; }

		String t = Thread.currentThread().getName();
		System.out.println("Server: " + t + " Processing Request " + id + " from " + clientId);

		try { Thread.sleep(duration); } catch (Exception e) {}

		System.out.println("Server: " + t + " Completed Request " + id + " from " + clientId);
		return clientId + " task completed in " + duration + " ms";
	}
}

public class Server {
	public static void main(String[] a) throws Exception {
		LocateRegistry.createRegistry(1099);
		Naming.rebind("rmi://localhost:1099/TaskServer", new TaskServiceImpl());
		System.out.println("Server Ready");
		System.out.println("Yuvan Sri Darshan SA");
		System.out.println("2117250020532");
	}
}
```

### Client.java

```java
// Yuvan Sri Darshan SA
// 2117250020532

import java.rmi.*;
import java.util.Scanner;

public class Client {
	public static void main(String[] a) {
		Scanner sc = new Scanner(System.in);

		System.out.print("Enter number of clients: ");
		int n = sc.nextInt();

		String[] ids = new String[n];
		int[] dur = new int[n];

		for (int i = 0; i < n; i++) {
			System.out.print("Enter Client ID and duration (ms) for client " + (i + 1) + ": ");
			ids[i] = sc.next();
			dur[i] = sc.nextInt();
		}

		long start = System.currentTimeMillis();

		Thread[] th = new Thread[n];
		for (int i = 0; i < n; i++) {
			final String id = ids[i];
			final int d = dur[i];

			th[i] = new Thread(() -> {
				try {
					TaskService s = (TaskService) Naming.lookup("rmi://localhost:1099/TaskServer");
					long t1 = System.currentTimeMillis();
					System.out.println(id + ": Request Sent");
					String r = s.executeTask(id, d);
					System.out.println(r + " (took " + (System.currentTimeMillis() - t1) + " ms)");
				} catch (Exception e) {
					System.out.println("Client Error: " + e.getMessage());
				}
			});
			th[i].start();
		}

		for (Thread t : th) {
			try { t.join(); } catch (Exception e) {}
		}

		System.out.println("\nTotal time = " + (System.currentTimeMillis() - start) + " ms");
		sc.close();
		System.out.println("Yuvan Sri Darshan SA");
		System.out.println("2117250020532");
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

### Output 11

![Output 11](output/11.png)

### Output 12

![Output 12](output/12.png)

### Output 13

![Output 13](output/13.png)

### Output 14

![Output 14](output/14.png)

### Output 15

![Output 15](output/15.png)

### Output 16

![Output 16](output/16.png)

### Output 17

![Output 17](output/17.png)

### Output 18

![Output 18](output/18.png)

### Output 19

![Output 19](output/19.png)

