# Day 04 – Linux File Permissions & Ownership

[⬅️ Day 03](../Day-03-User-Group-Management/README.md) | [🏠 Main README](../README.md) | [Day 05 ➡️](../Day-05-Process-Management/README.md)

## Overview

On Day 4 I learned about **file permissions and ownership**. This is an important concept because in Linux we need to control **who** can read, write, and execute each file. I built a small project folder that looks like a real-world project (scripts, logs, config) and set the right permissions for each file.

## Learning Objectives

- Understand read (`r`), write (`w`), and execute (`x`) permissions
- Read the permission string shown by `ls -l`
- Convert permissions to numbers (`755`, `644`, `640`)
- Change permissions with `chmod`
- Change ownership with `chown` and group ownership with `chgrp`
- Inspect file metadata with `stat`
- Understand default permissions with `umask`

## Topics Covered

### Read, write, execute

| Permission | Symbol | On a file | On a directory |
| --- | :---: | --- | --- |
| Read | `r` | View the content | List the contents |
| Write | `w` | Change the content | Create/delete files inside |
| Execute | `x` | Run it as a program/script | Enter it with `cd` |

### Who the permissions apply to

```text
-rwxr-xr-x
│└┬┘└┬┘└┬┘
│ │  │  └── Others (o): everyone else
│ │  └───── Group  (g): members of the file's group
│ └──────── Owner  (u): the user who owns the file
└────────── File type: - = file, d = directory
```

### Permission numbers

Each permission has a value. Add them up for each group (owner, group, others):

| Permission | Value |
| --- | :---: |
| `r` read | 4 |
| `w` write | 2 |
| `x` execute | 1 |
| `-` none | 0 |

| Number | Permissions | Meaning |
| :---: | :---: | --- |
| 7 | `rwx` | 4 + 2 + 1: read, write, execute |
| 6 | `rw-` | 4 + 2: read, write |
| 5 | `r-x` | 4 + 1: read, execute |
| 4 | `r--` | read only |
| 0 | `---` | no access |

### The three permission values I used

| Mode | String | Owner | Group | Others | Typical use |
| :---: | :---: | --- | --- | --- | --- |
| **755** | `rwxr-xr-x` | read, write, execute | read, execute | read, execute | Scripts and programs everyone may run, but only the owner may edit |
| **644** | `rw-r--r--` | read, write | read | read | Normal files and config files that others may read |
| **640** | `rw-r-----` | read, write | read | no access | Sensitive files like logs: the team can read, others can't see them |

### Ownership

Every file has an **owner (user)** and a **group**. `ls -l` shows both:

```text
-rwxr-xr-x 1 owner group 0 date scripts/deploy.sh
```

### File metadata

`stat` shows detailed information: size, permissions (in both forms, e.g. `0755/-rwxr-xr-x`), owner UID/GID, and access/modify/change times.

### Default permissions (`umask`)

New files start from `666` and new directories from `777`. The `umask` value is subtracted (masked out):

| umask | New file | New directory |
| :---: | :---: | :---: |
| `0002` (my default) | `664` → `rw-rw-r--` | `775` → `rwxrwxr-x` |
| `027` | `640` → `rw-r-----` | `750` → `rwxr-x---` |

## Commands Practiced

| Command | What it does | Example |
| --- | --- | --- |
| `mkdir` | Create directories | `mkdir scripts logs config` |
| `cd` | Change directory | `cd devops-project` |
| `touch` | Create empty files | `touch scripts/deploy.sh` |
| `ls -l` | Long listing with permissions and owner | `ls -l` |
| `stat` | Detailed file metadata | `stat scripts/deploy.sh` |
| `chmod` | Change permissions | `chmod 755 scripts/deploy.sh` |
| `chown` | Change owner (and group) | `sudo chown $USER:$USER scripts/deploy.sh` |
| `chgrp` | Change group only | `sudo chgrp <group> logs/application.log` |
| `umask` | Show or set the default permission mask | `umask` / `umask 027` |
| `sudo` | Run as administrator | `sudo chown ...` |

### `chmod` – two ways

```bash
chmod 755 scripts/deploy.sh   # numeric mode
chmod +x scripts/deploy.sh    # symbolic mode: add execute for everyone
chmod u+x,g-w file.txt        # symbolic: add x for owner, remove w for group
```

### `chown` and `chgrp`

```bash
sudo chown $USER:$USER scripts/deploy.sh   # owner:group  ($USER = my username)
sudo chgrp <group> logs/application.log    # change only the group
```

## Practical Implementation

### DevOps project structure

I created a project that looks like a small real-world deployment folder:

```bash
mkdir devops-project
cd devops-project

mkdir scripts logs config

touch scripts/deploy.sh
touch logs/application.log
touch config/app.conf

chmod 755 scripts/deploy.sh
chmod 640 logs/application.log
chmod 644 config/app.conf

sudo chown $USER:$USER scripts/deploy.sh

ls -l
stat scripts/deploy.sh
umask
```

Resulting structure:

```text
devops-project/
├── scripts/
│   └── deploy.sh          # 755  rwxr-xr-x  (executable script)
├── logs/
│   └── application.log    # 640  rw-r-----  (private log)
└── config/
    └── app.conf           # 644  rw-r--r--  (readable config)
```

### Why these permissions?

- **`deploy.sh` → 755:** it's a script, so it needs execute permission. Others can run it but only I can change it.
- **`application.log` → 640:** logs can contain sensitive information. My group can read it, but other users cannot.
- **`app.conf` → 644:** config files usually need to be readable, but only the owner should edit them.

### Testing `umask`

```bash
umask                 # check the current mask
touch test.txt
mkdir test-folder
ls -l test.txt        # see the default file permissions
ls -ld test-folder    # -d shows the folder itself, not its contents

umask 027             # stricter mask for this shell session
touch secure.txt
mkdir secure-folder
```

With `umask 027`, new files get `640` and new folders get `750`, so "others" get no access at all.

## Mini Project

The **`devops-project`** folder above is the Day 4 mini project: a realistic folder structure with correct permissions for scripts, logs, and configuration files.

## What I Learned

- `ls -l` shows the permission string, owner, and group of every file.
- Permission numbers are just sums: `r=4`, `w=2`, `x=1`.
- `755` is for executables, `644` for readable files, `640` for private files.
- `chown` changes ownership and usually needs `sudo`.
- `stat` gives much more detail than `ls -l`.
- `umask` controls the permissions that new files and folders get.

## Challenges Faced

| Problem | What happened | Fix / lesson |
| --- | --- | --- |
| `touch script/deploy.sh` | The folder is named `scripts` (with an **s**), so the path didn't exist | Checked with `ls` and used the correct path `scripts/deploy.sh` |
| `sudo chown $USER:$USER script/deploy.sh` | Same wrong folder name, so `chown` couldn't find the file | Used `pwd`, `ls -la`, and `find . -name "deploy.sh"` to find the real path, then ran the command on `scripts/deploy.sh` |

## Conclusion

Day 4 taught me how Linux protects files. Permissions are not just theory: choosing `755`, `644`, or `640` is a real security decision in DevOps projects. I also learned that a single missing letter in a path (`script` vs `scripts`) causes errors, and that `find` is a great tool for checking where a file really is.

---

[⬅️ Day 03](../Day-03-User-Group-Management/README.md) | [🏠 Main README](../README.md) | [Day 05 ➡️](../Day-05-Process-Management/README.md)
