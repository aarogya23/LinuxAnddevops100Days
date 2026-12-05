# Day 05 – Linux Process Management

[⬅️ Day 04](../Day-04-File-Permissions/README.md) | [🏠 Main README](../README.md) | [Day 06 ➡️](../Day-06-Linux-Networking/README.md)

## Overview

On Day 5 I learned about **Linux processes**. In Linux, whenever we run an application or execute a command, a **process** is created. I learned how to check running processes, monitor system resources, and build a simple **process monitoring project** using a Bash script that saves its report to a log file.

## Learning Objectives

- Understand what a process is
- Identify processes by their **PID** (Process ID)
- List and monitor running processes
- Stop a process with `kill`
- Check memory and disk usage
- Write my first monitoring **Bash script** and save its output to a log file

## Topics Covered

| Topic | Description |
| --- | --- |
| Understanding Linux processes | A process is a running program. Every command I run creates at least one process. |
| Process identification | Each process has a unique number called the **PID**. |
| Listing processes | `ps` shows a snapshot of processes; `ps aux` shows all of them. |
| Process monitoring | `top` shows processes live, updating every few seconds. |
| Process termination | `kill <PID>` sends a signal asking a process to stop. |
| System resource monitoring | `free -h` (memory) and `df -h` (disk). |
| Bash scripting | A script is a text file with commands that run one after another. |

## Commands Practiced

| Command | What it does |
| --- | --- |
| `ps` | Shows processes running in the current terminal |
| `ps aux` | Shows **all** processes from all users, with CPU and memory usage |
| `top` | Live, updating view of processes (press `q` to quit) |
| `kill` | Sends a signal to a process (default: ask it to terminate) |
| `free -h` | Shows memory (RAM) and swap usage in readable units |
| `df -h` | Shows disk usage of each filesystem |
| `date` | Shows the current date and time |
| `wc -l` | Counts lines |
| `chmod` | Changes permissions (used here to make the script executable) |

### Examples

```bash
ps                    # processes in this terminal
ps aux                # every process on the system
ps aux | wc -l        # count the lines = (roughly) the number of processes
top                   # live monitor, press q to quit
kill <PID>            # replace <PID> with a real process ID
free -h
df -h
date
```

### Understanding `ps aux` columns

| Column | Meaning |
| --- | --- |
| `USER` | Who owns the process |
| `PID` | Process ID |
| `%CPU` | CPU usage |
| `%MEM` | Memory usage |
| `STAT` | Process state (e.g. `R` running, `S` sleeping) |
| `START` / `TIME` | When it started / how much CPU time it used |
| `COMMAND` | The command that started the process |

> `ps aux | wc -l` also counts the header line, so the real number of processes is one less.

## Practical Implementation

### Project structure

```bash
mkdir Process-Management
cd Process-Management
mkdir scripts logs
touch scripts/monitor.sh
touch logs/process.log
```

```text
Day-05-Process-Management/
├── scripts/
│   └── monitor.sh      # the monitoring script
└── logs/
    └── process.log     # where the report is saved (generated, not committed)
```

- The **`scripts/`** folder contains my monitoring script.
- The **`logs/`** folder stores the monitoring results.

### Steps

```bash
nano scripts/monitor.sh                 # write the script
chmod +x scripts/monitor.sh             # give it execute permission
./scripts/monitor.sh                    # run it and see the output in the terminal
./scripts/monitor.sh > logs/process.log # save the output to the log file
cat logs/process.log                    # read the saved report
```

## Mini Project

### 📜 `scripts/monitor.sh`

[View the script](./scripts/monitor.sh)

```bash
echo "Linux Process Monitoring"
echo "Date: $(date)"

echo "----------------------------------"
echo "Running Processes:"
ps aux

echo "----------------------------------"
echo "Total process:"
ps aux | wc -l


echo "----------------------------------"
echo "Memory Usage:"
free -h

echo "---------------------------------"
echo "Disk Usage:"
df -h
```

> 📝 **Note:** My original project folder was deleted after Day 5. This script was carefully **transcribed from my Day 5 screen recording**, where the full file is visible in the `nano` editor.

### What the script does

| Section | Command | Purpose |
| --- | --- | --- |
| Title + date | `echo "Date: $(date)"` | `$(date)` runs `date` and puts its output inside the text |
| Running processes | `ps aux` | Lists every running process |
| Total processes | `ps aux \| wc -l` | Counts the lines of `ps aux` output |
| Memory usage | `free -h` | Shows RAM and swap usage |
| Disk usage | `df -h` | Shows disk space for each filesystem |

### What the log file is for

`logs/process.log` stores a **snapshot** of the system at the moment the script ran. Saving reports to a file means I can check the monitoring information later, compare different runs, or share it.

> The log file is **not committed** to this repository, because it would contain a full list of processes from my machine. Run the script yourself to generate it:
>
> ```bash
> ./scripts/monitor.sh > logs/process.log
> ```

### How `>` (output redirection) works

```bash
./scripts/monitor.sh > logs/process.log
```

- Normally a command prints its output to the terminal (standard output).
- `>` **redirects** that output into a file instead.
- If the file exists, `>` **overwrites** it. Use `>>` to **append** instead.

## What I Learned

- Every running program is a process with its own PID.
- `ps aux` gives a full snapshot; `top` gives a live view.
- Commands can be combined with pipes: `ps aux | wc -l`.
- `$(command)` inserts a command's output into text.
- A script needs execute permission (`chmod +x`) before running with `./`.
- `>` saves output to a file, which is the basic idea behind log management.

## Challenges Faced

| Problem | What happened | Fix / lesson |
| --- | --- | --- |
| `./scripts/montior` | Typo in the script name | Corrected it to `./scripts/monitor.sh` |
| `./scripts/monitor.sh > logs/prcoess.log` | Typo in the log name (`prcoess`), so the output went into a **new** file, `prcoess.log` | `cat logs/process.log` printed nothing. Running `tree` showed both files. Lesson: `>` creates whatever filename you type, so check spelling carefully |

## Conclusion

On Day 5 I learned about Linux processes, basic system monitoring, Bash scripting, and log management. I created a simple process monitoring project using only Linux commands. The redirection typo taught me a useful lesson: Linux does exactly what you type. Every day I'm improving my practical knowledge and building a stronger foundation in Linux and DevOps.

---

[⬅️ Day 04](../Day-04-File-Permissions/README.md) | [🏠 Main README](../README.md) | [Day 06 ➡️](../Day-06-Linux-Networking/README.md)
