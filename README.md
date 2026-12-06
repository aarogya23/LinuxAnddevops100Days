# 🚀 100 Days of DevOps Challenge

![Progress](https://img.shields.io/badge/Progress-9%2F100%20days-blue)
![OS](https://img.shields.io/badge/OS-Linux%20Mint%2022.3-87CF3E?logo=linuxmint&logoColor=white)
![Shell](https://img.shields.io/badge/Shell-Bash-4EAA25?logo=gnubash&logoColor=white)

> Learning Linux and DevOps one day at a time: hands-on, in the terminal, and documented in public.

---

## 📖 Introduction

This repository documents my **100 Days of DevOps** learning journey. Every day I practice Linux commands, learn system administration concepts, do hands-on exercises, write small Bash scripts, and build practical mini projects.

Each day has its own folder with a `README.md` that explains:

- what I learned,
- the commands I practiced (with simple explanations),
- the hands-on work I did,
- the mistakes I made and how I fixed them.

I started with **Linux fundamentals**, because Linux is one of the most important foundations of DevOps.

---

## 🎯 My Learning Goals

- Build a strong, practical foundation in **Linux**
- Become comfortable working in the **terminal** and with **Bash**
- Understand **system administration**: users, permissions, processes, networking, and packages
- Write small **Bash scripts** that automate useful tasks
- Learn something new **every day** and document it clearly
- Grow step by step toward becoming a **DevOps engineer**

---

## 💻 Learning Environment

| Item | Details |
| --- | --- |
| Operating System | Linux Mint 22.3 |
| Base Distribution | Ubuntu 24.04 LTS |
| Laptop | Acer Nitro V 15 |
| Shell | Bash |
| Challenge | 100 Days of DevOps |

---

## 🛠️ Technologies and Tools

These are the tools I have actually used so far (Days 1–9):

| Category | Tools |
| --- | --- |
| Operating system | Linux Mint (Ubuntu-based) |
| Shell & scripting | Bash, shell scripts (`.sh`) |
| Text editor | `nano` (also VS Code via `code .`) |
| Package management | APT (`apt`), `dpkg` |
| Process monitoring | `ps`, `top`, `htop`, `pgrep`, `pidof` |
| Networking | `ip`, `ping`, `nslookup`, `dig`, `ss`, `curl`, `wget`, `traceroute` |
| Programming | Java (OpenJDK 17: `javac`, `java`) |
| Other software | Arduino IDE (AppImage) |
| Containers | Docker (Docker Desktop), Nginx image |
| Version control | Git & GitHub |

---

## 📅 Daily Progress

**Progress: 9 / 100 days completed (9%)**

```text
[█████░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░] 9%
```

| Day | Topic | Status | Folder |
| :---: | --- | :---: | --- |
| 01 | Linux Fundamentals | ✅ Completed | [Day-01-Linux-Fundamentals](./Day-01-Linux-Fundamentals/README.md) |
| 02 | Filesystem Navigation & File Management | ✅ Completed | [Day-02-Filesystem-Navigation](./Day-02-Filesystem-Navigation/README.md) |
| 03 | Linux User & Group Management | ✅ Completed | [Day-03-User-Group-Management](./Day-03-User-Group-Management/README.md) |
| 04 | Linux File Permissions & Ownership | ✅ Completed | [Day-04-File-Permissions](./Day-04-File-Permissions/README.md) |
| 05 | Linux Process Management | ✅ Completed | [Day-05-Process-Management](./Day-05-Process-Management/README.md) |
| 06 | Linux Networking Fundamentals | ✅ Completed | [Day-06-Linux-Networking](./Day-06-Linux-Networking/README.md) |
| 07 | Linux Package Management | ✅ Completed | [Day-07-Package-Management](./Day-07-Package-Management/README.md) |
| 08 | Linux Process Management & System Monitoring | ✅ Completed | [Day-08-Process-Monitoring](./Day-08-Process-Monitoring/README.md) |
| 09 | Docker Fundamentals & Containerization | ✅ Completed | [Day-09-Docker-Fundamentals](./Day-09-Docker-Fundamentals/README.md) |
| 10–100 | *To be announced* | 🔜 Upcoming | — |

---

## ✅ Completed Days (1–9)

| Day | What I did |
| :---: | --- |
| 01 | First steps in the terminal: navigation, files and directories, system information, help pages, intro to permissions |
| 02 | Absolute vs relative paths, reading files, counting with `wc`, searching with `find`, `sort` and `uniq` |
| 03 | Users, groups, `id`, `umask`, `getent passwd`, created a `learner` user, exit status `$?`, ran the Arduino IDE AppImage |
| 04 | Built a small `devops-project` structure and practiced `chmod 755/644/640`, `chown`, `stat`, and `umask` |
| 05 | Process basics and my first monitoring script: `monitor.sh` |
| 06 | IP addresses, interfaces, `ping`, DNS lookups, routing table, listening ports, HTTP headers with `curl` |
| 07 | APT package management, installed OpenJDK 17, built and debugged a `TextToBinary` Java mini project |
| 08 | Deeper process inspection, `htop`, `pgrep`, jobs, signals, priorities, and a `system-monitor.sh` report script |
| 09 | Docker basics: troubleshot Docker Desktop, contexts, `docker info`, ran `hello-world`, deployed Nginx with port mapping |

---

## 🗺️ Upcoming Learning Roadmap

Days **10–100** are placeholders. I will add each day's folder and notes only **after** I complete it.

<details>
<summary>Click to view Days 10–100</summary>

| Days | Status |
| --- | --- |
| Day 10 – Day 20 | 🔜 Upcoming |
| Day 21 – Day 40 | 🔜 Upcoming |
| Day 41 – Day 60 | 🔜 Upcoming |
| Day 61 – Day 80 | 🔜 Upcoming |
| Day 81 – Day 100 | 🔜 Upcoming |

</details>

---

## 📂 Repository Structure

```text
LinuxAnddevops100Days/
│
├── README.md
├── .gitignore
│
├── Day-01-Linux-Fundamentals/
│   └── README.md
├── Day-02-Filesystem-Navigation/
│   └── README.md
├── Day-03-User-Group-Management/
│   └── README.md
├── Day-04-File-Permissions/
│   └── README.md
├── Day-05-Process-Management/
│   ├── scripts/
│   │   └── monitor.sh
│   ├── logs/                  # process.log is generated locally (not committed)
│   └── README.md
├── Day-06-Linux-Networking/
│   └── README.md
├── Day-07-Package-Management/
│   ├── mini-project/
│   │   └── TextToBinary.java
│   └── README.md
├── Day-08-Process-Monitoring/
│   ├── scripts/
│   │   └── system-monitor.sh
│   ├── logs/
│   │   └── system-monitor.log  # sanitized sample output
│   └── README.md
└── Day-09-Docker-Fundamentals/
    └── README.md
```

---

## 🧭 How to Explore This Repository

1. Start with the **[Daily Progress](#-daily-progress)** table above.
2. Open a day's folder and read its `README.md`. Every day follows the same layout:
   - Overview → Learning Objectives → Topics Covered → Commands Practiced → Practical Implementation → Mini Project → What I Learned → Challenges Faced → Conclusion
3. Try the commands yourself in a Linux terminal.
4. Run the scripts on your own machine:

```bash
git clone https://github.com/aarogya23/LinuxAnddevops100Days.git
cd LinuxAnddevops100Days

# Day 5 – process monitoring script
cd Day-05-Process-Management
chmod +x scripts/monitor.sh
./scripts/monitor.sh > logs/process.log
cat logs/process.log

# Day 8 – system monitoring report
cd ../Day-08-Process-Monitoring
chmod +x scripts/system-monitor.sh
./scripts/system-monitor.sh
```

> ⚠️ Read any command before running it, especially commands that use `sudo`, `rm`, or `kill`.

---

## 🌱 Learning Outcomes (So Far)

After the first 9 days, I can:

- Navigate the Linux filesystem confidently using absolute and relative paths
- Create, read, move, rename, and delete files and directories
- Inspect users and groups, and create a new user account
- Read and set file permissions using numeric modes (`755`, `644`, `640`)
- List, find, monitor, and stop processes
- Check memory, disk, and CPU usage from the terminal
- Inspect network interfaces, test connectivity, and query DNS
- Install, remove, and inspect software with APT
- Compile and run a Java program from the terminal
- Run containers with Docker, map ports, and serve a web page with Nginx
- Write simple Bash scripts and save their output to log files with `>`
- Read error messages and fix my own mistakes (typos, wrong paths, missing semicolons)

---

## 🙏 Acknowledgement of Continuous Learning

This repository is a **learning journal**, not a finished product. I make mistakes, fix them, and write them down, because the mistakes are part of the learning. As I keep going, I will come back to earlier days and improve my notes and scripts.

If you are also learning Linux or DevOps, feel free to follow along. Suggestions and feedback are always welcome.

**Learning Linux one day at a time.** 🐧

---

<p align="center">Made with ❤️ by <a href="https://github.com/aarogya23">aarogya23</a></p>
