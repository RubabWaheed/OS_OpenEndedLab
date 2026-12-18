# Requirements

## Operating system
- Any Linux system: Ubuntu, Fedora, Kali (VM) or WSL. A terminal is all that is needed.
- Tested on a Debian-based virtual machine (Linux 6.x) with bash 5.

## Shell tools used
All of these ship with a normal Linux install (GNU coreutils, util-linux, procps, e2fsprogs).

| Task | Commands |
|---|---|
| 1 | `pwd`, `ls`, `mkdir`, `echo`, `cat`, `printf`, `cp`, `mv`, `wc`, `find` |
| 2 | `grep`, `head`, `tail`, `find`, `ls -S`, `sort`, `touch`, `tree` (optional; `find`/`ls -R` used if missing) |
| 3 | `id`, `groups`, `getent`, `groupadd`, `usermod`, `chmod`, `chgrp`, `stat`, `sudo` |
| 5 | `lsblk`, `blkid`, `df`, `mount`, `findmnt`, `losetup`, `mkfs.ext4`, `dumpe2fs`, `file` |
| 6 | `ps`, `top`, `nice`, `renice`, `kill`, `pgrep`, `sleep` |

Optional install of extras on Debian/Ubuntu:

```bash
sudo apt update
sudo apt install tree e2fsprogs util-linux procps
```

## Privileges
- Tasks 1, 2, 4 and 6: normal user is enough.
- Task 3: needs administrator rights for `groupadd`, `usermod`, `chgrp` (the script calls `sudo` automatically when not root).
- Task 5: inspection works as a normal user (`blkid` may need `sudo` to show output). The optional `--loop-demo` needs `sudo` and should be run on a VM only, with instructor permission.

## Python (Task 4)
- Python 3.8 or newer. **No third-party packages** are needed; `scheduler.py` uses only the standard library (`json`).

```bash
python3 --version
cd task4_scheduling && python3 scheduler.py
```

## Git (to publish this repository)
- `git` 2.x

```bash
git init
git add .
git commit -m "Add OS lab: Rubab Waheed 242201041"
git branch -M main
git remote add origin https://github.com/<your-username>/os-lab-rubab-waheed-242201041.git
git push -u origin main
```
