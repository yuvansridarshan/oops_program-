# Exp 10 - Client Server Connection using Sockets

## Program

### server.java

```java
package task;

// Yuvan Sri Darshan SA
// 2117250020532

import java.net.*;
import java.io.*;

class server {
	public static void main(String[] args) {
		System.out.println("----------------------------");
		System.out.println("Yuvan Sri Darshan SA");
		System.out.println("2117250020532");
		System.out.println("----------------------------");

		try {
			ServerSocket ss = new ServerSocket(5050);
			System.out.println("Server started...");

			while (true) {
				System.out.println("Server: Waiting...");

				try (Socket s = ss.accept();
					 BufferedReader in = new BufferedReader(new InputStreamReader(s.getInputStream()));
					 PrintWriter out = new PrintWriter(s.getOutputStream(), true)) {

					System.out.println("Server: Client Connected");
					String msg = in.readLine();
					if (msg == null)
						msg = "";
					System.out.println("Server: Received: " + msg);
					out.println("Welcome Client");
				}

				System.out.println("Server: Connection Closed");
			}
		} catch (BindException e) {
			System.out.println("Port 5000 is already in use.");
		} catch (Exception e) {
			System.out.println("Server Error: " + e.getMessage());
		}
	}
}
```

### client.java

```java
package task;

// Yuvan Sri Darshan SA
// 2117250020532

import java.net.*;
import java.io.*;
import java.util.Scanner;

class client {
	public static void main(String[] args) {
		String host = "localhost";
		System.out.println("----------------------------");
		System.out.println("Yuvan Sri Darshan SA");
		System.out.println("2117250020532");
		System.out.println("----------------------------");

		if (args.length > 0)
			host = args[0];

		try (Socket s = new Socket(host, 5050);
			 PrintWriter out = new PrintWriter(s.getOutputStream(), true);
			 BufferedReader in = new BufferedReader(new InputStreamReader(s.getInputStream()));
			 Scanner sc = new Scanner(System.in)) {

			System.out.println("Client: Connected Successfully");
			System.out.print("Enter message: ");
			String msg = sc.nextLine();
			out.println(msg);
			System.out.println("Client: " + msg);
			String reply = in.readLine();
			if (reply != null)
				System.out.println("Client: Reply: " + reply);
		} catch (UnknownHostException e) {
			System.out.println("Unable to connect to the server.");
		} catch (ConnectException e) {
			System.out.println("Unable to connect to the server.");
		} catch (Exception e) {
			System.out.println("Connection Error.");
		}

		System.out.println("Client: Socket Closed");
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

