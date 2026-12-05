# Day 01 – Linux Fundamentals

[⬅️ Back to main README](../README.md) | [Day 02 ➡️](../Day-02-Filesystem-Navigation/README.md)

## Overview

Day 1 is the start of my 100 Days of DevOps challenge. I started with **Linux fundamentals**, because Linux is one of the most important foundations of DevOps. I opened the terminal and learned the basic commands to move around the system, create and remove files and folders, check system information, and get help when I don't know a command.

## Learning Objectives

- Understand what Linux is and why it matters for DevOps
- Get comfortable using the Linux terminal
- Navigate between directories
- Create, copy, move, rename, read, and delete files and folders
- Check basic system information (user, host, kernel, memory, disk)
- Use manual pages and `--help` to learn commands
- Get a first look at file permissions and `sudo`

## Topics Covered

| Topic | Description |
| --- | --- |
| Introduction to Linux | Linux is an open-source operating system that runs most servers, cloud machines, and containers. |
| Linux terminal | A text interface where I type commands. The program that reads commands is the **shell** (I use **Bash**). |
| Basic Linux commands | Commands like `pwd`, `ls`, and `cd` to look around the filesystem. |
| Directory and file operations | Creating, copying, moving, renaming, and deleting files and directories. |
| System information | Commands that show the current user, hostname, kernel, date, uptime, memory, and disk usage. |
| Manual pages and help | `man` and `--help` show how a command works and which options it accepts. |
| Introduction to permissions | Every file has an owner and permissions. `chmod`, `chown`, and `sudo` control access. |

## Commands Practiced

### 📁 Navigation

| Command | What it does |
| --- | --- |
| `pwd` | **P**rint **W**orking **D**irectory: shows where I am right now |
| `ls` | Lists files and folders in the current directory |
| `cd` | **C**hange **D**irectory: moves into another folder |

```bash
pwd               # e.g. /home/<user>
ls                # list names
ls -l             # long listing (permissions, owner, size, date)
ls -a             # include hidden files (names starting with .)
cd /etc           # go to an absolute path
cd ..             # go up one level (parent directory)
cd ~              # go to my home directory
cd Desktop        # go into the Desktop folder (relative path)
```

### 🗂️ Files and directories

| Command | What it does |
| --- | --- |
| `mkdir` | Creates a new directory |
| `rmdir` | Removes an **empty** directory |
| `touch` | Creates an empty file (or updates a file's timestamp) |
| `cp` | Copies a file or directory |
| `mv` | Moves a file, or renames it |
| `rm` | Removes (deletes) a file |
| `cat` | Prints the contents of a file |
| `nano` | Opens a simple text editor in the terminal |

```bash
mkdir reports                 # create a folder
touch notes.txt               # create an empty file
touch files1.txt files2.txt   # create several files at once
cp notes.txt notes-copy.txt   # copy a file
mv notes.txt csvfile.txt      # rename a file
cat files1.txt                # show a file's content
nano files1.txt               # edit a file (Ctrl+O save, Ctrl+X exit)
rm csvfile.txt                # delete a file
rmdir reports                 # delete an empty folder
```

> ⚠️ `rm` deletes files permanently. There is no recycle bin in the terminal.

### 🖥️ System information

| Command | What it does |
| --- | --- |
| `whoami` | Shows the current username |
| `hostname` | Shows the computer's name |
| `uname -a` | Shows kernel name, version, and system architecture |
| `date` | Shows the current date and time |
| `uptime` | Shows how long the system has been running, plus load average |
| `free -h` | Shows RAM and swap usage in human-readable units (`-h`) |
| `df -h` | Shows disk space usage for each mounted filesystem |
| `top` | Shows a live, updating list of running processes (press `q` to quit) |

```bash
whoami
hostname
uname -a
date
uptime
free -h
df -h
top
```

### 📚 Getting help

| Command | What it does |
| --- | --- |
| `man ls` | Opens the manual page for `ls` (press `q` to quit, `/` to search) |
| `ls --help` | Prints a short help summary for `ls` directly in the terminal |

```bash
man ls
ls --help
```

### 🔐 Introduction to permissions

| Command | What it does |
| --- | --- |
| `chmod` | **Ch**ange **mod**e: changes a file's read/write/execute permissions |
| `chown` | **Ch**ange **own**er: changes who owns a file |
| `sudo` | Runs a command with administrator (root) privileges |

```bash
chmod +x script.sh              # make a script executable
sudo chown $USER:$USER file.txt # make me the owner of file.txt
sudo apt update                 # sudo is needed for system-wide changes
```

> These are only introduced here. I study permissions properly on [Day 04](../Day-04-File-Permissions/README.md).

## Practical Implementation

In my Day 1 terminal session I practiced the following, step by step:

1. Checked my location with `pwd` and listed files with `ls`.
2. Moved around the system: `cd /etc`, `cd ..` (up to `/`), `cd ~` (home), `cd Desktop`.
3. Created an empty file with `touch notes.txt` and a folder with `mkdir reports`.
4. Went into and out of the folder: `cd reports`, `ls`, `cd ..`.
5. Renamed a file with `mv notes.txt csvfile.txt` and deleted it with `rm csvfile.txt`.
6. Removed the folder with `rmdir reports`.
7. Created several files at once (`touch files1.txt files2.txt`, etc.), opened the folder in VS Code with `code .`, wrote some notes, and read them with `cat`.
8. Tried `find` and `sort` on my files, and ran `sudo apt update` for the first time.

## Mini Project

No mini project on Day 1. The focus was on learning the basic commands.

## What I Learned

- The terminal is fast and powerful once you know a few commands.
- `pwd`, `ls`, and `cd` are the "where am I / what's here / go there" commands.
- `rm` is for **files**, `rmdir` is for **empty directories**.
- `mv` both moves **and** renames files.
- `man` and `--help` are the first place to look when I'm unsure about a command.

## Challenges Faced

These happened during my Day 1 session:

| Problem | What happened | Fix / lesson |
| --- | --- | --- |
| `cd notes.txt` | Error: *Not a directory* | `cd` only works with directories, not files |
| `rm reports` | Error: *Is a directory* | Use `rmdir` (empty folder) instead of `rm` |
| `cd /etc parent directory` | Error: *too many arguments* | Comments in Bash must start with `#` |
| `tree -L 2` | `tree` was not installed | Some tools must be installed first with `apt` |
| `sudo apt install node` | *Unable to locate package* | The package name must be exact; search before installing |

## Conclusion

Day 1 was the beginning. I learned how to move around Linux, manage files and folders, and check basic system information. Making small mistakes, like trying to `cd` into a file, helped me understand how commands really work. My goal is to learn something new every day and keep building practical skills.

---

[⬅️ Back to main README](../README.md) | [Day 02 ➡️](../Day-02-Filesystem-Navigation/README.md)
