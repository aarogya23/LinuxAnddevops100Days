# Day 03 – Linux User & Group Management

[⬅️ Day 02](../Day-02-Filesystem-Navigation/README.md) | [🏠 Main README](../README.md) | [Day 04 ➡️](../Day-04-File-Permissions/README.md)

## Overview

On Day 3 I explored **Linux user and group management**, **password management**, and **installing software from the terminal**. Linux is a multi-user system, so it's important to know who you are, which groups you belong to, and how to create and manage users. I also learned how Linux reports success or failure through a command's **exit status**, and I installed the **Arduino IDE** using its AppImage file.

## Learning Objectives

- Identify the current user and their groups
- Understand user IDs (UID) and group IDs (GID)
- Read the default permission mask with `umask`
- View user account information with `getent passwd`
- Create a new user and set passwords
- Understand command exit status (`$?`)
- Run an AppImage application from the terminal

## Topics Covered

| Topic | Description |
| --- | --- |
| Linux users | Every person or service that uses the system has a user account with a unique **UID**. |
| Linux groups | Groups collect users together so permissions can be shared. Each group has a **GID**. |
| User identification | `whoami` and `id` show who I am. |
| Group membership | `groups` lists the groups my user belongs to. |
| Creating user accounts | `sudo adduser` creates a new user with a home directory. |
| Password management | `passwd` changes a password. |
| Command exit status | Every command returns a number: `0` means success, anything else means failure. |
| AppImage execution | An AppImage is a single portable application file. You make it executable and run it. |

## Commands Practiced

| Command | What it does |
| --- | --- |
| `whoami` | Displays the current username |
| `id` | Displays my user ID (UID), group ID (GID), and all my groups |
| `groups` | Shows the groups my user belongs to |
| `umask` | Shows the default permission mask for new files and folders |
| `getent passwd` | Displays user account information from the system's user database |
| `sudo` | Runs a command with administrator privileges |
| `adduser` | Creates a new user account (interactive) |
| `passwd` | Changes a user's password |
| `echo $?` | Prints the exit status of the last command |

### Who am I?

```bash
whoami      # current username
id          # uid=...(user) gid=...(group) groups=...
groups      # list of my groups
```

### Default permission mask

```bash
umask       # on my system this showed 0002
```

`umask` "removes" permissions from new files. More about this on [Day 04](../Day-04-File-Permissions/README.md).

### User account information

```bash
getent passwd           # all user accounts
getent passwd learner   # just one user
```

Each line has this format:

```text
username:x:UID:GID:full name:home directory:login shell
```

### Creating a user and setting a password

```bash
sudo adduser learner     # create the user "learner" (asks for a password and details)
sudo passwd learner      # set or change the password of "learner" (as admin)
passwd                   # change MY OWN password
```

- `sudo adduser learner` creates the user, a group with the same name, and a home folder `/home/learner`.
- `passwd` with no username changes the password of the current user.
- `sudo passwd <user>` lets an administrator set another user's password.

### Exit status

```bash
ls /home
echo $?     # 0  -> the last command succeeded

ls /does-not-exist
echo $?     # non-zero -> the last command failed
```

In Linux, `0` means **true / success** and any non-zero number means **false / failure**. Scripts use this to decide what to do next.

## Practical Implementation

### 1. Inspecting my user and groups

```bash
whoami
id
groups
umask
getent passwd
getent group
```

### 2. Creating the practice user `learner`

```bash
sudo adduser learner
```

`adduser` asked for my `sudo` password, then a new password for `learner`, and some optional details (I entered `learner` as the full name). Then I practiced password management:

```bash
passwd
```

The first attempt to change the password failed, and the second attempt succeeded.

### 3. Installing and running the Arduino IDE (AppImage)

I want to work on future Arduino and ESP32 IoT projects, so I installed the **Arduino IDE 2.3.11** from the official arduino.cc website using the Linux AppImage file.

```bash
sudo apt update
sudo apt upgrade -y
sudo apt install libfuse2 -y     # AppImages need FUSE to run on Ubuntu 24.04-based systems

cd ~/Downloads
chmod +x arduino-ide_2.3.11_Linux_64bit.AppImage   # give it execute permission
./arduino-ide_2.3.11_Linux_64bit.AppImage          # launch it from the terminal
```

On the first launch I accepted the terms of service, and the Arduino IDE 2.3.11 window opened.

### 4. Cleaning up the practice user (later)

After practicing, I removed the `learner` account:

```bash
sudo deluser learner
ps -u learner -f                    # check for processes still running as learner
sudo loginctl terminate-user learner
sudo deluser --remove-home learner  # delete the user and their home folder
getent passwd learner               # no output = user is gone
```

## Mini Project

**Arduino IDE installation via AppImage.** I downloaded the AppImage, made it executable with `chmod +x`, installed the `libfuse2` dependency, and launched the IDE directly from the terminal.

## What I Learned

- Every user has a UID and belongs to one or more groups (GID).
- `id` gives the most complete picture of a user in one command.
- `adduser` is the friendly way to create users on Ubuntu/Mint.
- `passwd` changes your own password; `sudo passwd <user>` changes someone else's.
- `echo $?` shows whether the last command succeeded (`0`) or failed (non-zero).
- An AppImage needs execute permission (`chmod +x`) before it can run.

## Challenges Faced

| Problem | What happened | Fix / lesson |
| --- | --- | --- |
| Changing the password | The first `passwd` attempt failed | Tried again carefully and it succeeded |
| Running the AppImage | AppImages depend on FUSE | Installed `libfuse2` before launching |
| Deleting `learner` | `deluser` could not finish while a process owned by `learner` was still running | Checked with `ps -u learner -f`, ended the session with `sudo loginctl terminate-user learner`, then deleted the user |

## Conclusion

Day 3 showed me how Linux handles multiple users and groups, and how the system says "success" or "failure" through exit codes. Installing the Arduino IDE from the terminal connected what I'm learning to my own future IoT projects. Strong Linux knowledge is an important foundation for becoming a better DevOps engineer, and I'm building it step by step.

---

[⬅️ Day 02](../Day-02-Filesystem-Navigation/README.md) | [🏠 Main README](../README.md) | [Day 04 ➡️](../Day-04-File-Permissions/README.md)
