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
