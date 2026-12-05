# Day 07 – Linux Package Management

[⬅️ Day 06](../Day-06-Linux-Networking/README.md) | [🏠 Main README](../README.md) | [Day 08 ➡️](../Day-08-Process-Monitoring/README.md)

## Overview

On Day 7 I learned how to manage software on Linux Mint (Ubuntu-based) using the **APT package manager**. I updated package lists, upgraded packages, searched for and inspected packages, and installed **Java (OpenJDK 17)**. Then I built a small Java mini project, **TextToBinary**, and compiled and ran it from the terminal.

## Learning Objectives

- Understand what a package manager does
- Update package lists and upgrade installed packages
- Install, remove, and purge software
- Search for packages and view package details
- List installed packages
- Clean the package cache and fix broken dependencies
- Install the Java JDK and compile/run a Java program

## Topics Covered

| Topic | Description |
| --- | --- |
| APT package manager | APT downloads software (packages) from online repositories and installs it with all its dependencies. |
| Updating package lists | `apt update` refreshes the list of available packages and versions. It doesn't install anything. |
| Upgrading packages | `apt upgrade` installs newer versions of packages that are already installed. |
| Installing and removing software | `install`, `remove`, and `purge`. |
| Searching packages | `apt search` finds packages by name or description. |
| Inspecting packages | `apt show` displays details; `apt list --installed` lists what's installed. |
| Cleaning package cache | `apt clean` deletes downloaded `.deb` files to free disk space. |
| Fixing broken dependencies | `apt --fix-broken install` repairs missing or broken dependencies. |
| Java JDK installation | The JDK (Java Development Kit) includes `javac` (compiler) and `java` (runtime). |

## Commands Practiced

| Command | What it does |
| --- | --- |
| `sudo apt update` | Refresh the package lists from the repositories |
| `sudo apt upgrade` | Upgrade all installed packages to newer versions |
| `sudo apt install <pkg>` | Install a package and its dependencies |
| `sudo apt remove <pkg>` | Remove a package but **keep** its configuration files |
| `sudo apt purge <pkg>` | Remove a package **and** its configuration files |
| `apt search <word>` | Search for packages |
| `apt show <pkg>` | Show details: version, size, dependencies, description |
| `apt list --installed` | List all installed packages |
| `sudo apt clean` | Delete the local cache of downloaded package files |
| `sudo apt --fix-broken install` | Fix broken or missing dependencies |

### Examples

```bash
sudo apt update                    # always run this first
sudo apt upgrade                   # upgrade installed packages
apt search openjdk                 # find Java packages
apt show openjdk-17-jdk            # details about one package
sudo apt install openjdk-17-jdk    # install Java 17 JDK
apt list --installed               # everything installed
apt list --installed | grep openjdk   # filter the list
sudo apt remove <package>          # uninstall, keep config
sudo apt purge <package>           # uninstall + delete config
sudo apt clean                     # free disk space used by the cache
sudo apt --fix-broken install      # repair dependency problems
```

### `update` vs `upgrade`

| `apt update` | `apt upgrade` |
| --- | --- |
| Downloads the **latest list** of packages | Actually **installs** newer versions |
| Changes nothing that is installed | Changes installed software |
| Run it **first** | Run it **after** `update` |

### `remove` vs `purge`

| `apt remove` | `apt purge` |
| --- | --- |
| Deletes the program | Deletes the program |
| **Keeps** configuration files | **Also deletes** configuration files |
| Good if you plan to reinstall later | Good for a completely clean uninstall |

## Practical Implementation

### 1. Updating and upgrading

```bash
sudo apt update
sudo apt upgrade
```

### 2. Searching for Java and installing OpenJDK 17

```bash
apt search openjdk
sudo apt install openjdk-17-jdk
```

### 3. Verifying the installation

```bash
java -version      # Java runtime version
javac -version     # Java compiler version
```

### 4. Practicing remove and purge

While exploring APT, I also practiced removing and purging Java, checking what was installed with `dpkg`, and reinstalling it:

```bash
dpkg -l | grep openjdk          # list installed OpenJDK packages
sudo apt purge openjdk-17-*     # remove the packages and their config files
sudo apt update
sudo apt install openjdk-17-*   # reinstall
```

### 5. Creating the Java workspace

```bash
cd Documents
mkdir JavaWork
cd JavaWork
touch TextToBinary.java
nano TextToBinary.java
```

## Mini Project

### ☕ TextToBinary: a text-to-binary converter in Java

The program asks the user for some text and prints the **binary representation** of each character.

[View the source code](./mini-project/TextToBinary.java)

```java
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
```

> 📝 **Note:** My original `JavaWork` folder was deleted later. This source code was **transcribed from my Day 7 screen recording**, showing the final version after I fixed both compile errors.

### How the code works

| Line | Explanation |
| --- | --- |
| `import java.util.Scanner;` | Imports `Scanner`, which reads keyboard input |
| `Scanner input = new Scanner(System.in);` | Creates a scanner that reads from the keyboard |
| `String text = input.nextLine();` | Reads one full line of text |
| `for (int i = 0; i < text.length(); i++)` | Loops over each character |
| `int character = text.charAt(i);` | Gets the character and stores its numeric (ASCII/Unicode) value |
| `Integer.toBinaryString(character)` | Converts that number to a binary string |
| `input.close();` | Closes the scanner |

### Compiling and running

```bash
javac TextToBinary.java   # compile: creates TextToBinary.class
ls                        # TextToBinary.class  TextToBinary.java
java TextToBinary         # run the compiled program (no .class extension!)
```

### The Java compilation and execution process

```text
TextToBinary.java  ──javac──►  TextToBinary.class  ──java──►  program runs on the JVM
 (source code,                  (bytecode, not human-
  human-readable)                readable, platform-independent)
```

1. **`javac`** (Java compiler) checks the source code for errors and translates it into **bytecode**, saved in a `.class` file.
2. **`java`** starts the **JVM** (Java Virtual Machine), which loads the `.class` file and runs the bytecode.
3. With `java`, you give the **class name** (`TextToBinary`), not the file name (`TextToBinary.class`).

### Real output from my session

```text
$ java TextToBinary
Enter Your text : hello
Binary Output:
1101000
1100101
1101100
1101100
1101111

$ java TextToBinary
Enter Your text : Hi
Binary Output:
1001000
1101001
```

For example, `h` has the character code 104, which is `1101000` in binary.

## What I Learned

- Always run `sudo apt update` before installing or upgrading.
- `remove` keeps configuration files; `purge` deletes them too.
- `apt search` and `apt show` help me find the right package name **before** installing.
- The JDK gives me `javac` to compile and `java` to run programs.
- Compiler error messages tell me the **file, line number, and problem**, so I should read them carefully.

## Challenges Faced

| Problem | What happened | Fix / lesson |
| --- | --- | --- |
| `sudo apt update4` | Typo, so APT printed its help text instead of updating | Read the output, then ran the correct command |
| `TextToBinary.java:1: error: ';' expected` | Missing semicolon after `import java.util.Scanner` | Opened the file in `nano` and added `;` |
| `TextToBinary.java:11: error: cannot find symbol ... variable inout` | Typo: `inout.nextLine()` instead of `input.nextLine()` | Fixed the variable name to `input`. After that, `javac` compiled with no errors |

## Conclusion

Day 7 showed me how software is installed and managed on Linux using APT. I also set up a Java development environment and built my first Java mini project directly from the terminal. Fixing the compile errors, a missing `;` and a typo, reminded me that reading error messages carefully is one of the most important skills in programming and DevOps.

---

[⬅️ Day 06](../Day-06-Linux-Networking/README.md) | [🏠 Main README](../README.md) | [Day 08 ➡️](../Day-08-Process-Monitoring/README.md)
