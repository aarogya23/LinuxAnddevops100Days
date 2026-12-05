# Day 02 – Filesystem Navigation & File Management

[⬅️ Day 01](../Day-01-Linux-Fundamentals/README.md) | [🏠 Main README](../README.md) | [Day 03 ➡️](../Day-03-User-Group-Management/README.md)

## Overview

On Day 2 I went deeper into the Linux filesystem. I practiced moving around with absolute and relative paths, creating and reading files, counting lines and words, searching for files, sorting text, finding unique lines, and deleting files.

## Learning Objectives

- Understand how the Linux filesystem is organized
- Know the difference between **absolute** and **relative** paths
- Create and read files from the terminal
- Count lines and words with `wc`
- Search for files and directories with `find`
- Sort text and remove duplicate lines with `sort` and `uniq`
- Delete files safely

## Topics Covered

| Topic | Description |
| --- | --- |
| Filesystem navigation | Linux uses a single tree that starts at `/` (root). My files live in `/home/<user>`. |
| Absolute paths | Start from `/`, e.g. `/home/<user>/Desktop/reports`. They work from anywhere. |
| Relative paths | Start from the current directory, e.g. `reports` or `../Desktop`. |
| File creation | `touch` creates empty files. |
| Reading files | `cat` prints a file's content. |
| Searching files | `find` searches for files or directories by type, name, etc. |
| Sorting and filtering text | `sort` orders lines; `uniq` removes repeated neighboring lines. |
| Counting words and lines | `wc -l` counts lines, `wc -w` counts words. |
| File deletion | `rm` deletes files. |

### Special path shortcuts

| Symbol | Meaning |
| --- | --- |
| `/` | Root directory (top of the tree) |
| `~` | My home directory |
| `.` | Current directory |
| `..` | Parent directory (one level up) |

## Commands Practiced

### `pwd` – where am I?

```bash
pwd
```

### `ls` – what's here?

```bash
ls
```

### `cd` – move around

```bash
cd Desktop          # relative path: Desktop inside the current folder
cd reports          # go into reports
cd ..               # go back up one level
cd ~                # go home
cd /home/$USER      # absolute path to home
```

### `touch` – create files

```bash
touch notes.txt
touch note1.txt note2.txt note3.txt   # create three files at once
```

### `cat` – read a file

```bash
cat note1.txt
```

### `wc` – count lines and words

```bash
wc -l note1.txt     # number of lines
wc -w note1.txt     # number of words
```

### `find` – search for files and directories

```bash
find . -type f      # all files under the current directory (.)
find . -type d      # all directories under the current directory
```

- `.` means "start searching here".
- `-type f` = regular files, `-type d` = directories.

### `sort` – sort lines

```bash
sort note1.txt      # print the lines of note1.txt in alphabetical order
```

### `uniq` – remove duplicate lines

```bash
sort note3.txt | uniq
```

`uniq` only removes duplicates that are **next to each other**, so I `sort` first and send the result to `uniq` with a pipe (`|`).

### `rm` – delete files

```bash
rm notes.txt
rm app.log note1.txt note2.txt note3.txt thingstodo.txt   # delete several files at once
```

## Practical Implementation

My Day 2 practice session on the Desktop:

```bash
cd Desktop
touch notes.txt
mkdir reports
rm notes.txt

cd reports
touch note1.txt note2.txt note3.txt
code .                   # opened the folder in VS Code and wrote some text into the files

cat note1.txt
wc -l note1.txt
wc -w note1.txt

find . -type f
find . -type d

sort note1.txt
sort note3.txt | uniq
```

Later I cleaned up the practice folder by deleting the files with `rm` and then removing the empty folder with `rmdir reports`.

## Mini Project

No separate mini project on Day 2. The practice folder `reports/` with `note1.txt`, `note2.txt`, and `note3.txt` was my hands-on exercise.

## What I Learned

- Absolute paths start at `/`; relative paths start from where I am.
- `wc` is a quick way to count lines and words in a file.
- `find . -type f` and `find . -type d` help me see what's inside a folder tree.
- The pipe `|` sends the output of one command into another (`sort file | uniq`).
- `uniq` needs sorted input to remove all duplicates.

## Challenges Faced

| Problem | What happened | Fix / lesson |
| --- | --- | --- |
| `wc -1 note1.txt` | Typed the number `1` instead of the letter `l` | The option is `-l` (lowercase **L**, for *lines*) |
| `find . -type t` | `t` is not a valid type | Valid types include `f` (file) and `d` (directory) |

## Conclusion

Day 2 made me more comfortable moving around the filesystem and working with files. I learned that small commands like `wc`, `sort`, and `uniq` become powerful when combined with pipes. I also learned to read options carefully, because `-l` and `-1` look very similar.

---

[⬅️ Day 01](../Day-01-Linux-Fundamentals/README.md) | [🏠 Main README](../README.md) | [Day 03 ➡️](../Day-03-User-Group-Management/README.md)
