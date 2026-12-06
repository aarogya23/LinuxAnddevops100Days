# Day 08 – Linux Process Management & System Monitoring

[⬅️ Day 07](../Day-07-Package-Management/README.md) | [🏠 Main README](../README.md) | [Day 09 ➡️](../Day-09-Docker-Fundamentals/README.md)

## Overview

On Day 8 I went deeper into **process management** and **system monitoring**. I inspected processes in detail, monitored them live with `top` and `htop`, found processes by name, learned how foreground and background jobs work, sent signals to processes, checked CPU, memory, and disk usage, and changed process priority. Finally, I wrote a **Bash system monitoring script** that generates a report and saves it to a log file.

## Learning Objectives

- Inspect processes in detail with different `ps` formats
- Monitor processes live with `top` and `htop`
- Find processes by name (`pgrep`, `pidof`)
- Manage foreground and background jobs (`&`, `jobs`, `bg`, `fg`, `Ctrl+Z`, `Ctrl+C`)
- Understand process signals and terminate processes with `kill`
- Monitor CPU, memory, and disk usage
- Change process priority with `nice` and `renice`
- Build a Bash script that creates a system monitoring report

## Topics Covered

| Topic | Description |
| --- | --- |
| Detailed process inspection | `ps`, `ps aux`, and `ps -ef` show processes in different formats. |
| Live process monitoring | `top` and `htop` update continuously. |
| Finding processes | `pgrep` and `pidof` return PIDs by program name. |
| Foreground and background jobs | Run commands in the background with `&`; control them with `jobs`, `bg`, `fg`. |
| Process termination | `kill` sends signals such as `SIGTERM` and `SIGKILL`. |
| CPU and memory monitoring | `free -h`, `uptime`, `nproc`, `lscpu`. |
| Disk usage | `df -h` (filesystems) and `du -sh` (a folder's size). |
| Process priority | `nice` starts a process with a priority; `renice` changes it later. |
| Bash system monitoring | A script that collects all key information into one report. |

### Key terms

| Term | Meaning |
| --- | --- |
| **PID** | Process ID: the unique number of a process |
| **PPID** | Parent Process ID: the process that started it |
| **UID** | User ID of the process owner |
| **Nice value** | Scheduling priority from `-20` (highest) to `19` (lowest). Default is `0` |

## Commands Practiced

### 🔍 Inspecting processes

| Command | What it does |
| --- | --- |
| `ps` | Processes in the current terminal |
| `ps aux` | All processes, BSD style: `USER`, `PID`, `%CPU`, `%MEM`, `STAT`, `COMMAND` |
| `ps -ef` | All processes, Unix style (full format), including the **PPID** column |

```bash
ps
ps aux
ps -ef
```

### 📊 Live monitoring

| Command | What it does |
| --- | --- |
| `top` | Live process view. Keys: `q` quit, `P` sort by CPU, `M` sort by memory |
| `htop` | Colorful, interactive process viewer (scroll, search, sort). Press `q` to quit |

```bash
top
sudo apt update
sudo apt install htop
htop
```

### 🔎 Finding processes

| Command | What it does |
| --- | --- |
| `pgrep firefox` | Prints the PIDs of processes named `firefox` |
| `pgrep -a firefox` | Prints the PIDs **and** full command lines |
| `pidof firefox` | Prints the PIDs of the running program `firefox` |

```bash
pgrep firefox
pgrep -a firefox
pidof firefox
```

> If Firefox isn't running, these commands return nothing.

### ⏯️ Foreground and background jobs

| Command / key | What it does |
| --- | --- |
| `command &` | Starts a command **in the background** |
| `jobs` | Lists jobs started from the current shell |
| `jobs -l` | Lists jobs **with their PIDs** |
| `bg` | Resumes a stopped job **in the background** |
| `fg` | Brings a job **to the foreground** |
| `Ctrl+Z` | **Suspends** (pauses) the foreground job |
| `Ctrl+C` | **Interrupts** (stops) the foreground job (sends `SIGINT`) |

```bash
sleep 300 &     # run sleep in the background for 300 seconds
jobs            # [1]+  Running   sleep 300 &
jobs -l         # same, plus the PID
fg              # bring it to the foreground (terminal is now busy)
# press Ctrl+Z  -> the job is suspended (Stopped)
bg              # continue it in the background
# fg %1 / bg %1 -> target job number 1 explicitly
```

**How it works:**

- A **foreground** process is attached to the terminal. You can't type new commands until it finishes.
- A **background** process runs while you keep using the terminal.
- `Ctrl+Z` pauses a foreground job; `bg` resumes it in the background; `fg` brings it back.
- `Ctrl+C` stops the foreground job.
- Job numbers like `%1` belong to the shell and are **not** the same as PIDs.

### 🛑 Terminating processes and signals

```bash
sleep 500 &
pgrep -a sleep      # find the PID
kill PID            # replace PID with the real number (sends SIGTERM)
kill -15 PID        # same thing, written explicitly
kill -9 PID         # force kill (SIGKILL), use only when necessary
```

| Signal | Number | Purpose |
| --- | :---: | --- |
| `SIGINT` | 2 | Interrupt (what `Ctrl+C` sends) |
| `SIGTERM` | 15 | Polite request to terminate. **Default** for `kill` |
| `SIGKILL` | 9 | Forced termination. The process can't ignore it |
| `SIGSTOP` | 19\* | Stops (pauses) a process. Can't be ignored |
| `SIGCONT` | 18\* | Continues a stopped process |

\* Numbers for `SIGSTOP`/`SIGCONT` are for common Linux architectures. Signal **names** are clearer and more portable.

> ⚠️ Try `SIGTERM` first so the process can clean up. Only terminate processes you own, and always double-check the PID.

### 💻 CPU, memory, and disk

| Command | What it does |
| --- | --- |
| `free -h` | RAM and swap usage. `available` = memory free for new programs |
| `uptime` | How long the system has been running, number of users, and **load average** (1, 5, 15 minutes) |
| `nproc` | Number of available CPU cores (processing units) |
| `lscpu` | Detailed CPU information (model, cores, threads, architecture) |
| `df -h` | Disk space used and available on each filesystem |
| `du -sh ~` | Total size of my home directory (`-s` summary, `-h` human-readable) |

```bash
free -h
uptime
nproc
lscpu
df -h
du -sh ~
```

> 💡 A load average close to the number from `nproc` means the CPU is fully busy.

### ⚖️ Process priority

```bash
nice -n 10 sleep 300 &           # start sleep with nice value 10 (lower priority)
ps -o pid,ni,comm -C sleep       # show PID, nice value, and command for "sleep"
renice 5 -p PID                  # change the nice value of a running process to 5
```

- `nice` sets the priority **when starting** a process.
- `renice` changes the priority of a process that is **already running**.
- Higher nice value = "nicer" to other processes = **lower** priority.
- Normal users can only make processes nicer (raise the value). Lowering it below `0` needs `sudo`.

## Practical Implementation

My recorded Day 8 terminal session:

```bash
ps
ps aux
ps -ef
top
htop                     # not installed yet
sudo apt update
sudo apt install htop
htop
pgrep firefox
pgrep -a firefox
pidof firefox
jobs                     # no background jobs in this shell yet
```

The job control, signal, CPU/disk, and priority commands above (`sleep 300 &`, `jobs -l`, `bg`, `fg`, `kill`, `uptime`, `nproc`, `lscpu`, `du -sh ~`, `nice`, `renice`) are part of my Day 8 study notes.

## Mini Project

### 🖥️ Bash System Monitoring Report

#### Project structure

```bash
cd Desktop
mkdir processMonitor
cd processMonitor
mkdir scripts logs
touch scripts/system-monitor.sh
touch logs/system-monitor.log
tree
```

```text
processMonitor/              (in this repo: Day-08-Process-Monitoring/)
├── scripts/
│   └── system-monitor.sh
└── logs/
    └── system-monitor.log
```

#### 📜 `scripts/system-monitor.sh`

[View the script](./scripts/system-monitor.sh)

```bash
echo "------- System Monitoring Reports ---------"

echo ""
echo "Current Date and Time:"
date

echo ""
echo "System Update:"
uptime

echo ""
echo "Memory Usage:"
free -h

echo ""
echo "Disk Usage:"
df -h

echo ""
echo "Top Running Process:"
ps aux --sort=-%cpu | head -n 6

echo ""

echo "------------- Report Completed -------------"
```

> This is my **original script**, copied unchanged from my Day 8 project folder.

#### What the script collects

| Section | Command | What it shows |
| --- | --- | --- |
| Date and time | `date` | When the report was created |
| System uptime | `uptime` | How long the system has been running + load average |
| Memory usage | `free -h` | RAM and swap usage |
| Disk usage | `df -h` | Space on each filesystem |
| Top 5 CPU processes | `ps aux --sort=-%cpu \| head -n 6` | The five processes using the most CPU |

**Why `head -n 6` for the top five?** `ps aux --sort=-%cpu` sorts processes by CPU usage, highest first (`-` = descending). The first line of `ps` output is the **header**, so 6 lines = 1 header + **5 processes**.

#### Running the script

```bash
chmod +x scripts/system-monitor.sh                       # make it executable
./scripts/system-monitor.sh                              # print the report in the terminal
./scripts/system-monitor.sh > logs/system-monitor.log    # save the report to the log file
cat logs/system-monitor.log                              # read the saved report
```

#### How output redirection works

```text
./scripts/system-monitor.sh  >  logs/system-monitor.log
└────────── command ───────┘ │  └──────── file ───────┘
                             └─ redirect standard output into the file
```

- Every command writes its normal output to **standard output (stdout)**, which is the terminal by default.
- `>` sends stdout **into a file** instead. Nothing is printed on screen.
- `>` **overwrites** the file each time. To keep old reports and add new ones at the end, use `>>`:

  ```bash
  ./scripts/system-monitor.sh >> logs/system-monitor.log
  ```

- Error messages go to **standard error (stderr)**, which `>` does **not** redirect. Use `2>` for errors, or `&>` for both.

#### Sample output

A sample report generated by the script is saved in [`logs/system-monitor.log`](./logs/system-monitor.log).

> 🔒 The sample log is my real output, **sanitized** for publishing: long browser command-line arguments (session IDs and internal tokens) in the "Top Running Process" section were shortened to `[...]`. Nothing else was changed.

#### Possible improvements (future)

- Add a shebang line (`#!/bin/bash`) at the top of the script
- Rename the "System Update:" heading to "System Uptime:"
- Add a timestamp to the log file name so each run creates a new report

## What I Learned

- `ps aux` and `ps -ef` show the same processes in different formats; `ps -ef` includes the PPID.
- `htop` is easier to read than `top`, but it must be installed first.
- `pgrep` and `pidof` quickly find PIDs by program name.
- `&`, `jobs`, `bg`, `fg`, `Ctrl+Z`, and `Ctrl+C` let me control what runs in my terminal.
- `kill` sends signals. `SIGTERM` is polite and `SIGKILL` is forced.
- `nice` and `renice` control how much CPU attention a process gets.
- A simple Bash script plus `>` creates a reusable system report.

## Challenges Faced

| Problem | What happened | Fix / lesson |
| --- | --- | --- |
| `htop` | Not installed by default | Installed it with `sudo apt install htop` |
| `./scripts/systen-monitor.sh > logs/system-monitor.log` | Typo (`systen`), so Bash reported *No such file or directory* | Used `tree` to compare the file names, then ran the correct command |

## Conclusion

Day 8 brought together everything I learned about processes so far. I can now inspect, find, control, prioritize, and stop processes, and check the health of my system. Writing `system-monitor.sh` showed me how a few simple commands become a useful monitoring tool, which is the kind of automation DevOps is all about.

---

[⬅️ Day 07](../Day-07-Package-Management/README.md) | [🏠 Main README](../README.md) | [Day 09 ➡️](../Day-09-Docker-Fundamentals/README.md)
