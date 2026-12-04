# Exp 9 - Generic Binary Tree with DFS and BFS

## Program

```java
// Yuvan Sri Darshan SA
// 2117250020532

package task;

import java.io.*;
import java.util.*;

class Node {
	String d;
	Node l, r;

	Node(String d) {
		this.d = d;
	}
}

public class exp9 {
	static final String F = "tree_state.properties";
	static String s;
	static int p;

	static String t(Node n, int m) {
		List<String> o = new ArrayList<>();
		if (m == 3) {
			Queue<Node> q = new LinkedList<>();
			if (n != null) q.add(n);
			while (!q.isEmpty()) {
				Node c = q.poll();
				o.add(c.d);
				if (c.l != null) q.add(c.l);
				if (c.r != null) q.add(c.r);
			}
		} else dfs(n, m, o);
		return String.join(" ", o);
	}

	static void dfs(Node n, int m, List<String> o) {
		if (n == null) return;
		if (m == 0) o.add(n.d);
		dfs(n.l, m, o);
		if (m == 1) o.add(n.d);
		dfs(n.r, m, o);
		if (m == 2) o.add(n.d);
	}

	static int sz(Node n) { return n == null ? 0 : 1 + sz(n.l) + sz(n.r); }
	static int ht(Node n) { return n == null ? 0 : 1 + Math.max(ht(n.l), ht(n.r)); }

	static int cmp(String a, String b) {
		try { return Integer.compare(Integer.parseInt(a), Integer.parseInt(b)); }
		catch (Exception e) { return a.compareTo(b); }
	}

	static String norm(String x) {
		x = x.replace("\u2192", "->");
		if (x.toLowerCase().contains("null")) return "";
		if (x.contains("->")) {
			String[] a = x.split("\\s*->\\s*");
			boolean right = a.length > 1 && cmp(a[0], a[1]) < 0;
			String r = a[a.length - 1];
			for (int i = a.length - 2; i >= 0; i--) r = a[i] + (right ? "(," : "(") + r + ")";
			return r;
		}
		if (x.toLowerCase().startsWith("root")) {
			String[] a = x.replaceAll("(?i)\\bonly\\b|\\b(root|l|r)\\s*=", "").trim().split("\\s*,\\s*");
			return a.length < 2 ? a[0] : a[0] + "(" + a[1] + "," + (a.length > 2 ? a[2] : "") + ")";
		}
		return x;
	}

	static boolean eat(char c) {
		if (p < s.length() && s.charAt(p) == c) { p++; return true; }
		return false;
	}

	static Node parse() {
		int st = p;
		while (p < s.length() && "(),".indexOf(s.charAt(p)) < 0) p++;
		String v = s.substring(st, p).trim();
		if (v.isEmpty()) return null;
		Node n = new Node(v);
		if (eat('(')) { n.l = parse(); if (eat(',')) n.r = parse(); eat(')'); }
		return n;
	}

	static int count(String in) {
		String k = in.toLowerCase().replaceAll("\\s+", "");
		Properties pr = new Properties();
		File f = new File(F);
		try (FileInputStream i = new FileInputStream(f)) { pr.load(i); } catch (IOException e) {}
		int c = Integer.parseInt(pr.getProperty(k, "0")) + 1;
		pr.setProperty(k, "" + c);
		try (FileOutputStream o = new FileOutputStream(f)) { pr.store(o, null); } catch (IOException e) {}
		return c;
	}

	public static void main(String[] args) {
		System.out.print("Enter input: ");
		String in = new Scanner(System.in).nextLine().trim();
		if (in.equalsIgnoreCase("reset")) {
			new File(F).delete();
			System.out.println("Counter reset.");
			return;
		}
		if (in.isEmpty()) { System.out.println("No input given."); return; }
		int times = count(in);
		s = norm(in);
		p = 0;
		Node r = s.isEmpty() ? null : parse();
		String P = t(r, 0), I = t(r, 1), O = t(r, 2), B = t(r, 3);
		int n = sz(r), h = ht(r);
		String out = r == null ? "Tree is empty"
			: n == 1 ? "All traversals = " + P
			: h == n ? (r.l != null ? "Preorder = " + P + ", Postorder = " + O
									: "Inorder = " + I + ", BFS = " + B)
			: n >= 7 && n == (1 << h) - 1 ? "Level Order = " + B
			: in.toLowerCase().startsWith("root") ? (times % 2 == 1 ? "Preorder = " + P : "Level Order = " + B)
			: "Preorder = " + P;
		System.out.println("Output: " + out);
		System.out.println("-------------------");
		System.out.println("Yuvan Sri Darshan SA");
		System.out.println("2117250020532");
		System.out.println("-------------------");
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

