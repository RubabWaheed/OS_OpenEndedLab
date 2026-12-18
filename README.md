<p align="center">
  <img src="docs/institute_banner.png" alt="Institute of Space Technology, KICSIT, Kahuta Campus" width="680">
</p>

<h1 align="center">🐧 Operating Systems Lab</h1>
<h3 align="center">Open-Ended Practice Lab: Linux Administration · CPU Scheduling · Process Management</h3>

<p align="center">
  <img src="https://img.shields.io/badge/Tasks-7%2F7%20complete-2ea44f?style=for-the-badge" alt="Tasks complete">
  <img src="https://img.shields.io/badge/Platform-Linux-FCC624?style=for-the-badge&logo=linux&logoColor=black" alt="Linux">
  <img src="https://img.shields.io/badge/Shell-Bash-4EAA25?style=for-the-badge&logo=gnubash&logoColor=white" alt="Bash">
  <img src="https://img.shields.io/badge/Python-3.8%2B-3776AB?style=for-the-badge&logo=python&logoColor=white" alt="Python">
  <img src="https://img.shields.io/badge/Class-BSCS--5--A-1d4e89?style=for-the-badge" alt="Class">
</p>

<p align="center">
  <a href="#-quick-start">🚀 Quick start</a> ·
  <a href="#-task-explorer">🧭 Task explorer</a> ·
  <a href="#-task-4-cpu-scheduling">📊 Scheduling</a> ·
  <a href="#-concept-check-quiz-yourself">🧠 Quiz yourself</a> ·
  <a href="#-faq">❓ FAQ</a>
</p>

---

## 👩‍🎓 Student card

| | |
|---|---|
| 👤 **Name** | Rubab Waheed |
| 🆔 **Registration No.** | 242201041 |
| 🏫 **Class** | BSCS-5-A |
| 📘 **Subject** | Operating Systems (Lab) |
| 👨‍🏫 **Submitted to** | Sir Uzair Hassan |
| 🏛️ **Institute** | Institute of Space Technology, KICSIT, Kahuta Campus |
| 📅 **Date** | 18 December 2026 |

## ✨ At a glance

| 🧩 Tasks | 🖼️ Screenshots | 📜 Scripts | 📊 Scheduling sets | ❓ Concept answers |
|:---:|:---:|:---:|:---:|:---:|
| **7** | **35** | **4 + 1 Python** | **3** (A, B, C) | **30** |

> [!NOTE]
> Every Linux command was really executed. The output is saved as **logs** and shown in **terminal screenshots**. The scheduling answers were verified with a script, and Sets A and B match the lab answer key.

## 🗺️ How the lab fits together

```mermaid
flowchart LR
    A[📁 Task 1<br/>Workspace] --> B[🔎 Task 2<br/>Search & verify]
    B --> C[🔐 Task 3<br/>Users & permissions]
    C --> D[📊 Task 4<br/>CPU scheduling]
    D --> E[💽 Task 5<br/>Disks & mounts]
    E --> F[⚙️ Task 6<br/>Processes & nice]
    F --> G[🧠 Task 7<br/>Concept check]
    G --> H[✅ Self-assessment]
    style A fill:#e8f1fb,stroke:#1d4e89
    style D fill:#fff3e0,stroke:#f58518
    style G fill:#e9f7ef,stroke:#2ea44f
    style H fill:#2ea44f,color:#fff,stroke:#2ea44f
```

## 📑 Table of contents
- [🚀 Quick start](#-quick-start)
- [🧭 Task explorer](#-task-explorer) (Tasks 1, 2, 3, 5, 6, click to expand)
- [📊 Task 4: CPU scheduling](#-task-4-cpu-scheduling)
- [🧠 Concept check: quiz yourself](#-concept-check-quiz-yourself)
- [✅ Progress checklist](#-progress-checklist)
- [📂 Repository structure](#-repository-structure)
- [🔒 Safety](#-safety)
- [❓ FAQ](#-faq)

---

## 🚀 Quick start

```bash
git clone https://github.com/<your-username>/os-lab-rubab-waheed-242201041.git
cd os-lab-rubab-waheed-242201041
```

Pick any task and run it (use the copy button on each block):

| Task | Command | Needs |
|---|---|---|
| 📁🔎 1 + 2 | `bash scripts/task1_task2_workspace.sh` | normal user |
| 🔐 3 | `bash scripts/task3_users_permissions.sh ./os_lab_workspace nobody` | `sudo` |
| 📊 4 | `cd task4_scheduling && python3 scheduler.py` | Python 3 |
| 💽 5 | `bash scripts/task5_disks_mounts.sh` (add `--loop-demo` on a VM) | read-only; demo needs `sudo` |
| ⚙️ 6 | `bash scripts/task6_processes.sh` | normal user |

> [!TIP]
> Want a log file like the lab asks? Use `bash scripts/task6_processes.sh | tee task6.log` or start `script task6.log` first. More details are in [requirements.md](requirements.md).

---

## 🧭 Task explorer
Click a task to expand its commands, results and screenshots.

<details>
<summary><b>📁 Task 1: Build and manage a project workspace</b></summary>

**Skills:** `pwd` · `ls -la` · `mkdir` · `echo/cat/printf` · `cp` · `mv` · `wc` · `find`

```bash
mkdir -p Project_Hub/{Design,Backend,Testing,Docs}                 # 4 sub-directories
echo 'PUT /api/users/{id} updates a user' >> Project_Hub/Backend/api_notes.txt   # append, don't overwrite
cp Project_Hub/Design/wireframes.txt Project_Hub/Docs/              # copy
mv Project_Hub/Docs/readme.txt Project_Hub/Docs/project_readme.txt  # rename
find Project_Hub -name "*.txt"                                      # find all .txt
wc -l -w -c Project_Hub/Backend/api_notes.txt                       # 4 lines, 24 words, 161 chars
```

| Operation | Result |
|---|---|
| copy vs move vs rename | `cp` keeps the original · `mv` relocates · rename = `mv` in the same directory |
| `wc` of `api_notes.txt` | **4** lines · **24** words · **161** characters |

<details><summary>📸 Screenshots (1.1 – 1.4h)</summary>

<p align="center"><img src="screenshots/task1_1_pwd_ls.png" width="720" alt="1.1 pwd and ls -la"><br><sub>1.1 pwd and ls -la</sub></p>
<p align="center"><img src="screenshots/task1_2_mkdir.png" width="720" alt="1.2 mkdir"><br><sub>1.2 mkdir</sub></p>
<p align="center"><img src="screenshots/task1_3_create_files.png" width="720" alt="1.3 create files"><br><sub>1.3 create files</sub></p>
<p align="center"><img src="screenshots/task1_4a_cat.png" width="720" alt="1.4a cat"><br><sub>1.4a cat</sub></p>
<p align="center"><img src="screenshots/task1_4b_append.png" width="720" alt="1.4b append"><br><sub>1.4b append</sub></p>
<p align="center"><img src="screenshots/task1_4c_copy.png" width="720" alt="1.4c copy"><br><sub>1.4c copy</sub></p>
<p align="center"><img src="screenshots/task1_4d_backup.png" width="720" alt="1.4d backup"><br><sub>1.4d backup</sub></p>
<p align="center"><img src="screenshots/task1_4e_move.png" width="720" alt="1.4e move"><br><sub>1.4e move</sub></p>
<p align="center"><img src="screenshots/task1_4f_rename.png" width="720" alt="1.4f rename"><br><sub>1.4f rename</sub></p>
<p align="center"><img src="screenshots/task1_4g_find_txt.png" width="720" alt="1.4g find .txt"><br><sub>1.4g find .txt</sub></p>
<p align="center"><img src="screenshots/task1_4h_wc.png" width="720" alt="1.4h wc"><br><sub>1.4h wc</sub></p>

</details>

📄 Full log: [`logs/task1_workspace.log`](logs/task1_workspace.log)

</details>

<details>
<summary><b>🔎 Task 2: Search, text processing and verification</b></summary>

**Skills:** `grep -rn` · `head` · `tail` · `find -empty` · `ls -S` · tree

```bash
grep -rn -i 'api' Project_Hub --include='*.txt'      # file names + line numbers
head -n 4 file ; tail -n 2 file                      # first 4 / last 2 lines
find Project_Hub -type f -empty                      # empty files
find Project_Hub -type f -printf '%s %p\n' | sort -rn | head -n 1   # largest file
```

Largest file: **`Backend/api_notes.txt` (161 bytes)**.

```text
Project_Hub
|-- Backend
|   `-- api_notes.txt
|-- Design
|   `-- wireframes.txt
|-- Docs
|   |-- empty_notes.txt
|   `-- project_readme.txt
`-- Testing
    |-- test_cases.txt
    |-- test_cases.txt.bak
    `-- wireframes.txt
4 directories, 7 files
```

> `tree` was not installed, so `find` and `ls -R` were used (the drawing above is what `tree` prints).

<details><summary>📸 Screenshots</summary>

<p align="center"><img src="screenshots/task2_1_grep.png" width="720" alt="2.1 grep"><br><sub>2.1 grep</sub></p>
<p align="center"><img src="screenshots/task2_2_head_tail.png" width="720" alt="2.2 head and tail"><br><sub>2.2 head and tail</sub></p>
<p align="center"><img src="screenshots/task2_3_empty_largest.png" width="720" alt="2.3 empty and largest file"><br><sub>2.3 empty and largest file</sub></p>
<p align="center"><img src="screenshots/task2_4_ls_find_structure.png" width="720" alt="2.4 ls -R and find"><br><sub>2.4 ls -R and find</sub></p>
<p align="center"><img src="screenshots/task2_4_tree_view.png" width="720" alt="2.4 tree view"><br><sub>2.4 tree view</sub></p>

</details>

📄 Full log: [`logs/task2_search.log`](logs/task2_search.log)

</details>

<details>
<summary><b>🔐 Task 3: Users, groups, permissions and ownership</b></summary>

**Skills:** `id` · `groups` · `groupadd` · `usermod -aG` · `chmod` · `chgrp` · `stat`

```bash
groupadd DevTeam && usermod -aG DevTeam nobody && getent group DevTeam   # DevTeam:x:30002:nobody
chmod 750 Project_Hub/Backend                                            # drwxr-x---
chgrp DevTeam Project_Hub/Docs/project_readme.txt                        # group now DevTeam
```

#### 🔢 Permission cheat-sheet (each change verified with `ls -l` and `stat`)

| Mode | Symbolic | 👤 Owner | 👥 Group | 🌍 Others |
|:---:|:---:|---|---|---|
| **750** (dir) | `rwxr-x---` | read, write, enter | read, enter | ❌ nothing |
| **600** | `rw-------` | read, write | ❌ | ❌ |
| **644** | `rw-r--r--` | read, write | read | read |
| **400** | `r--------` | read | ❌ | ❌ |
| **755** | `rwxr-xr-x` | read, write, execute | read, execute | read, execute |

> [!IMPORTANT]
> **r = 4, w = 2, x = 1**, added per class. `640` = 6 (rw) + 4 (r) + 0 = `rw-r-----`. On a **directory**, `x` means you may *enter* it (`cd`) and reach things inside.

<details><summary>📸 Screenshots</summary>

<p align="center"><img src="screenshots/task3_1_identity.png" width="720" alt="3.1 identity and groups"><br><sub>3.1 identity and groups</sub></p>
<p align="center"><img src="screenshots/task3_2_groupadd.png" width="720" alt="3.2 groupadd and usermod"><br><sub>3.2 groupadd and usermod</sub></p>
<p align="center"><img src="screenshots/task3_3_chmod.png" width="720" alt="3.3 chmod 750/600/644/400/755"><br><sub>3.3 chmod 750/600/644/400/755</sub></p>
<p align="center"><img src="screenshots/task3_4_owner_group.png" width="720" alt="3.4 owner and group of every file"><br><sub>3.4 owner and group of every file</sub></p>
<p align="center"><img src="screenshots/task3_5_chgrp.png" width="720" alt="3.5 chgrp DevTeam"><br><sub>3.5 chgrp DevTeam</sub></p>

</details>

📄 Full log: [`logs/task3_permissions.log`](logs/task3_permissions.log)

</details>

<details>
<summary><b>💽 Task 5: Disks, partitions, file systems and mounts</b></summary>

**Skills:** `lsblk` · `blkid` · `df -h` · `findmnt` · `mount` · `losetup`

| Question | Answer |
|---|---|
| System disk | `/dev/vda`, 256 G, **ext4**, mounted on `/` |
| Mount mode of `/` | **rw** (read-write); tool disks like `/opt/claude-code` are **ro** |
| Fullest file system | `/dev/vdc` at **93 %** (`df -h \| sort -k5 -rn`) |
| UUID demo (real ext4 image) | `384c1423-5b6a-40f3-bc0a-b1966167654f`, label `LABDISK`, confirmed with `blkid` **and** `file -s` / `dumpe2fs` |

```bash
# Optional challenge: full mount workflow on a loop file (VM only)
dd if=/dev/zero of=disk.img bs=1M count=50 && mkfs.ext4 -q -F -L LABDISK disk.img
sudo losetup -f --show disk.img      # /dev/loop0
sudo mount /dev/loop0 mnt_demo && df -h mnt_demo && findmnt mnt_demo   # ext4, rw
sudo umount mnt_demo && sudo losetup -d /dev/loop0                     # clean up
```

> [!NOTE]
> The cloud VM's virtual disks have no UUID or label, so a real ext4 image file was used for those parts. Platform-internal mount rows are omitted from the logs.

<details><summary>📸 Screenshots</summary>

<p align="center"><img src="screenshots/task5_1_lsblk.png" width="720" alt="5.1 lsblk"><br><sub>5.1 lsblk</sub></p>
<p align="center"><img src="screenshots/task5_2_lsblk_f_blkid.png" width="720" alt="5.2 lsblk -f and blkid"><br><sub>5.2 lsblk -f and blkid</sub></p>
<p align="center"><img src="screenshots/task5_2_ext4_image_uuid.png" width="720" alt="5.2 / 5.3 ext4 image: label and UUID"><br><sub>5.2 / 5.3 ext4 image: label and UUID</sub></p>
<p align="center"><img src="screenshots/task5_3_findmnt.png" width="720" alt="5.3 findmnt"><br><sub>5.3 findmnt</sub></p>
<p align="center"><img src="screenshots/task5_4_mounted.png" width="720" alt="5.4 mounted file systems"><br><sub>5.4 mounted file systems</sub></p>
<p align="center"><img src="screenshots/task5_5_df.png" width="720" alt="5.5 df -h"><br><sub>5.5 df -h</sub></p>
<p align="center"><img src="screenshots/task5_6_findmnt_list.png" width="720" alt="5.6 sources and mount points"><br><sub>5.6 sources and mount points</sub></p>
<p align="center"><img src="screenshots/task5_7_mount_options.png" width="720" alt="5.7 mount options (rw)"><br><sub>5.7 mount options (rw)</sub></p>
<p align="center"><img src="screenshots/task5_loop_mount_challenge.png" width="720" alt="Loop-file mount challenge"><br><sub>Loop-file mount challenge</sub></p>

</details>

📄 Logs: [`logs/task5_disks_mounts.log`](logs/task5_disks_mounts.log) · [`task5_ext4_image.log`](logs/task5_ext4_image.log) · [`task5_loop_mount.log`](logs/task5_loop_mount.log)

</details>

<details>
<summary><b>⚙️ Task 6: Process monitoring and priority control</b></summary>

**Skills:** `ps` · `top` · `nice` · `renice` · `kill` · `pgrep`

```bash
sleep 600 &                         # PID 763
ps -o pid,pri,ni,cmd -p 763         # PRI 19, NI 0
renice -n 10 -p 763                 # old priority 0, new priority 10
ps -o pid,pri,ni,cmd -p 763         # PRI 9,  NI 10
kill 763 ; pgrep -x sleep || echo gone
```

| Concept | Takeaway |
|---|---|
| Nice range | **−20 to 19**, lower nice = **higher** priority |
| Nice 0 vs nice 15 | under CPU contention the nice 0 process gets a bigger CPU share |
| Raise vs lower | a normal user can **raise** nice (5 → 12 works) but **not lower** it (5 → 0 gives *Permission denied*); only root may |

<details><summary>📸 Screenshots</summary>

<p align="center"><img src="screenshots/task6_1_ps.png" width="720" alt="6.1 ps"><br><sub>6.1 ps</sub></p>
<p align="center"><img src="screenshots/task6_2_memory.png" width="720" alt="6.2 most memory"><br><sub>6.2 most memory</sub></p>
<p align="center"><img src="screenshots/task6_3_renice_kill.png" width="720" alt="6.3 renice and kill"><br><sub>6.3 renice and kill</sub></p>
<p align="center"><img src="screenshots/task6_4_nice_0_vs_15.png" width="720" alt="6.4 nice 0 vs 15"><br><sub>6.4 nice 0 vs 15</sub></p>
<p align="center"><img src="screenshots/task6_nice_permission_denied.png" width="720" alt="Raise vs lower nice (as a normal user)"><br><sub>Raise vs lower nice (as a normal user)</sub></p>

</details>

📄 Logs: [`logs/task6_processes.log`](logs/task6_processes.log) · [`task6_nice_permission.log`](logs/task6_nice_permission.log)

</details>


---

## 📊 Task 4: CPU scheduling
**FCFS** vs **non-preemptive SJF**.  `TAT = CT − Arrival` · `WT = TAT − Burst` · averages = sum ÷ n.  Reproduce it with `python3 task4_scheduling/scheduler.py`.

| Set | FCFS avg WT | SJF avg WT | Difference | FCFS avg TAT | SJF avg TAT | 🏆 Better |
|:--:|:--:|:--:|:--:|:--:|:--:|:--:|
| **A** | 6.83 | 4.33 | **2.50** | 10.67 | 8.17 | SJF |
| **B** | 6.80 | 5.80 | **1.00** | 10.80 | 9.80 | SJF |
| **C** | 5.17 | 4.00 | **1.17** | 8.00 | 6.83 | SJF |

> [!IMPORTANT]
> **Why SJF wins on average waiting time:** every job's burst delays everyone queued behind it, so putting the shortest jobs first minimises the total delay. The price is **starvation risk** for long jobs (in Set A, P2 and P4 wait 10 and 11 under SJF versus 4 and 6 under FCFS).


<details open>
<summary><b>📘 Set A (given): P1–P6</b></summary>

Max turnaround under FCFS: **P6 (15)** · Min waiting under SJF: **P1 (0)**.

| Process | P1 | P2 | P3 | P4 | P5 | P6 |
|---|---|---|---|---|---|---|
| Arrival | 0 | 2 | 3 | 5 | 6 | 8 |
| Burst | 6 | 4 | 1 | 7 | 2 | 3 |

<p align="center"><img src="docs/gantt_set_a.png" width="760" alt="Gantt charts Set A"></p>

<details>
<summary><b>FCFS table</b></summary>

Order: P1 → P2 → P3 → P4 → P5 → P6

| Process | Arrival | Burst | Start | Completion | Turnaround | Waiting |
|:--:|:--:|:--:|:--:|:--:|:--:|:--:|
| P1 | 0 | 6 | 0 | 6 | 6 | 0 |
| P2 | 2 | 4 | 6 | 10 | 8 | 4 |
| P3 | 3 | 1 | 10 | 11 | 8 | 7 |
| P4 | 5 | 7 | 11 | 18 | 13 | 6 |
| P5 | 6 | 2 | 18 | 20 | 14 | 12 |
| P6 | 8 | 3 | 20 | 23 | 15 | 12 |
| **Average** | | | | | **10.67** | **6.83** |

</details>
<details>
<summary><b>Non-preemptive SJF table and decisions</b></summary>

Order: P1 → P3 → P5 → P6 → P2 → P4

| Process | Arrival | Burst | Start | Completion | Turnaround | Waiting |
|:--:|:--:|:--:|:--:|:--:|:--:|:--:|
| P1 | 0 | 6 | 0 | 6 | 6 | 0 |
| P2 | 2 | 4 | 12 | 16 | 14 | 10 |
| P3 | 3 | 1 | 6 | 7 | 4 | 3 |
| P4 | 5 | 7 | 16 | 23 | 18 | 11 |
| P5 | 6 | 2 | 7 | 9 | 3 | 1 |
| P6 | 8 | 3 | 9 | 12 | 4 | 1 |
| **Average** | | | | | **8.17** | **4.33** |

**Scheduling decisions**

- t=0: available ['P1(bt=6)'] -> pick P1 (smallest burst = 6)
- t=6: available ['P2(bt=4)', 'P3(bt=1)', 'P4(bt=7)', 'P5(bt=2)'] -> pick P3 (smallest burst = 1)
- t=7: available ['P2(bt=4)', 'P4(bt=7)', 'P5(bt=2)'] -> pick P5 (smallest burst = 2)
- t=9: available ['P2(bt=4)', 'P4(bt=7)', 'P6(bt=3)'] -> pick P6 (smallest burst = 3)
- t=12: available ['P2(bt=4)', 'P4(bt=7)'] -> pick P2 (smallest burst = 4)
- t=16: available ['P4(bt=7)'] -> pick P4 (smallest burst = 7)

</details>


</details>

<details>
<summary><b>📗 Set B (given): P1–P5</b></summary>

SJF order P1 → P4 → P2 → P3 → P5.

| Process | P1 | P2 | P3 | P4 | P5 |
|---|---|---|---|---|---|
| Arrival | 0 | 1 | 2 | 4 | 5 |
| Burst | 7 | 3 | 4 | 1 | 5 |

<p align="center"><img src="docs/gantt_set_b.png" width="760" alt="Gantt charts Set B"></p>

<details>
<summary><b>FCFS table</b></summary>

Order: P1 → P2 → P3 → P4 → P5

| Process | Arrival | Burst | Start | Completion | Turnaround | Waiting |
|:--:|:--:|:--:|:--:|:--:|:--:|:--:|
| P1 | 0 | 7 | 0 | 7 | 7 | 0 |
| P2 | 1 | 3 | 7 | 10 | 9 | 6 |
| P3 | 2 | 4 | 10 | 14 | 12 | 8 |
| P4 | 4 | 1 | 14 | 15 | 11 | 10 |
| P5 | 5 | 5 | 15 | 20 | 15 | 10 |
| **Average** | | | | | **10.80** | **6.80** |

</details>
<details>
<summary><b>Non-preemptive SJF table and decisions</b></summary>

Order: P1 → P4 → P2 → P3 → P5

| Process | Arrival | Burst | Start | Completion | Turnaround | Waiting |
|:--:|:--:|:--:|:--:|:--:|:--:|:--:|
| P1 | 0 | 7 | 0 | 7 | 7 | 0 |
| P2 | 1 | 3 | 8 | 11 | 10 | 7 |
| P3 | 2 | 4 | 11 | 15 | 13 | 9 |
| P4 | 4 | 1 | 7 | 8 | 4 | 3 |
| P5 | 5 | 5 | 15 | 20 | 15 | 10 |
| **Average** | | | | | **9.80** | **5.80** |

**Scheduling decisions**

- t=0: available ['P1(bt=7)'] -> pick P1 (smallest burst = 7)
- t=7: available ['P2(bt=3)', 'P3(bt=4)', 'P4(bt=1)', 'P5(bt=5)'] -> pick P4 (smallest burst = 1)
- t=8: available ['P2(bt=3)', 'P3(bt=4)', 'P5(bt=5)'] -> pick P2 (smallest burst = 3)
- t=11: available ['P3(bt=4)', 'P5(bt=5)'] -> pick P3 (smallest burst = 4)
- t=15: available ['P5(bt=5)'] -> pick P5 (smallest burst = 5)

</details>


</details>

<details>
<summary><b>📙 Set C (my own workload)</b></summary>

Designed with an **idle CPU at the start** (first arrival at t = 3) and **two equal bursts** (P2 and P4 both 2, tie broken by earlier arrival).

| Process | P1 | P2 | P3 | P4 | P5 | P6 |
|---|---|---|---|---|---|---|
| Arrival | 3 | 4 | 5 | 6 | 9 | 10 |
| Burst | 5 | 2 | 4 | 2 | 1 | 3 |

<p align="center"><img src="docs/gantt_set_c.png" width="760" alt="Gantt charts Set C"></p>

<details>
<summary><b>FCFS table</b></summary>

Order: P1 → P2 → P3 → P4 → P5 → P6

| Process | Arrival | Burst | Start | Completion | Turnaround | Waiting |
|:--:|:--:|:--:|:--:|:--:|:--:|:--:|
| P1 | 3 | 5 | 3 | 8 | 5 | 0 |
| P2 | 4 | 2 | 8 | 10 | 6 | 4 |
| P3 | 5 | 4 | 10 | 14 | 9 | 5 |
| P4 | 6 | 2 | 14 | 16 | 10 | 8 |
| P5 | 9 | 1 | 16 | 17 | 8 | 7 |
| P6 | 10 | 3 | 17 | 20 | 10 | 7 |
| **Average** | | | | | **8.00** | **5.17** |

</details>
<details>
<summary><b>Non-preemptive SJF table and decisions</b></summary>

Order: P1 → P2 → P5 → P4 → P6 → P3

| Process | Arrival | Burst | Start | Completion | Turnaround | Waiting |
|:--:|:--:|:--:|:--:|:--:|:--:|:--:|
| P1 | 3 | 5 | 3 | 8 | 5 | 0 |
| P2 | 4 | 2 | 8 | 10 | 6 | 4 |
| P3 | 5 | 4 | 16 | 20 | 15 | 11 |
| P4 | 6 | 2 | 11 | 13 | 7 | 5 |
| P5 | 9 | 1 | 10 | 11 | 2 | 1 |
| P6 | 10 | 3 | 13 | 16 | 6 | 3 |
| **Average** | | | | | **6.83** | **4.00** |

**Scheduling decisions**

- t=0: no process has arrived, CPU idle until t=3
- t=3: available ['P1(bt=5)'] -> pick P1 (smallest burst = 5)
- t=8: available ['P2(bt=2)', 'P3(bt=4)', 'P4(bt=2)'] -> pick P2 (smallest burst = 2)
- t=10: available ['P3(bt=4)', 'P4(bt=2)', 'P5(bt=1)', 'P6(bt=3)'] -> pick P5 (smallest burst = 1)
- t=11: available ['P3(bt=4)', 'P4(bt=2)', 'P6(bt=3)'] -> pick P4 (smallest burst = 2)
- t=13: available ['P3(bt=4)', 'P6(bt=3)'] -> pick P6 (smallest burst = 3)
- t=16: available ['P3(bt=4)'] -> pick P3 (smallest burst = 4)

</details>


</details>

Full write-up: [`docs/task4_scheduling_solutions.md`](docs/task4_scheduling_solutions.md)


---

## 🧠 Concept check: quiz yourself
Click a question to reveal the answer. Try answering **aloud** first, in 2–3 sentences.


### A. Files and text

<details>
<summary><b>1. Absolute vs relative path?</b></summary>

An absolute path starts at the root (/home/user/Project_Hub/Docs) and means the same thing wherever you are. A relative path (Docs/readme.txt, ../Backend) is interpreted from the current working directory.

</details>

<details>
<summary><b>2. cp vs mv?</b></summary>

cp duplicates a file or directory (-r for directories) and leaves the original. mv moves it to a new location, or renames it when the destination is in the same directory; no second copy is created.

</details>

<details>
<summary><b>3. > vs >>?</b></summary>

>  overwrites a file (or creates it); >> appends and keeps the existing data.

</details>

<details>
<summary><b>4. What do -l and -a do in ls?</b></summary>

-l gives the long format (permissions, owner, group, size, date, name); -a shows all entries including hidden ones that start with a dot, plus . and ..

</details>

<details>
<summary><b>5. What do wc -l, -w, -c count?</b></summary>

-l counts lines, -w counts words and -c counts bytes (characters in plain ASCII text); -m counts characters.

</details>

<details>
<summary><b>6. How does grep search many files? File name?</b></summary>

grep -r searches a directory tree recursively, or you can give several files or a wildcard. Use -H to always print the file name (default with several files) and -n for line numbers; -l lists only matching file names.

</details>

<details>
<summary><b>7. What makes a file hidden?</b></summary>

Its name starts with a dot (.bashrc). ls hides it unless you use -a. It is only a naming convention, not a security feature.

</details>

<details>
<summary><b>8. find vs grep?</b></summary>

find searches for files by attributes (name, size, type, time, permissions) in the directory tree. grep searches for text patterns inside file contents.

</details>

### B. Users and permissions

<details>
<summary><b>9. Primary vs supplementary group?</b></summary>

The primary group is the default group given to files a user creates (one per user, stored in /etc/passwd). Supplementary groups are extra groups that grant additional access (listed in /etc/group).

</details>

<details>
<summary><b>10. Which files store accounts and groups?</b></summary>

/etc/passwd stores user accounts, /etc/shadow stores password hashes, /etc/group stores groups and their members.

</details>

<details>
<summary><b>11. Why use sudo?</b></summary>

sudo runs a single command with administrator (root) rights after checking the user is allowed, so you do not have to work as root all the time. It limits risk and logs what was done.

</details>

<details>
<summary><b>12. Explain rwx for owner, group, others.</b></summary>

Permissions come in three sets: owner (u), group (g) and others (o). Each set has r (read, 4), w (write, 2) and x (execute, 1). -rwxr-x--- means the owner can do everything, the group can read and execute, others have no access.

</details>

<details>
<summary><b>13. Convert rw-r--r-- to octal and 750 to rwx.</b></summary>

rw-r--r-- = 110 100 100 = 644. 750 = 7 5 0 = rwxr-x---.

</details>

<details>
<summary><b>14. What does x mean on a directory?</b></summary>

It lets you enter the directory (cd) and access items inside it by name. Without x, even readable files inside cannot be opened.

</details>

<details>
<summary><b>15. chmod vs chown vs chgrp?</b></summary>

chmod changes the permission bits, chown changes the owner (and optionally the group with user:group), chgrp changes only the group.

</details>

<details>
<summary><b>16. Why is 777 dangerous?</b></summary>

Everyone on the system can read, modify and execute the file, so any user or compromised program can change or replace it. Grant only the permissions that are needed.

</details>

### C. CPU scheduling

<details>
<summary><b>17. Why is CPU scheduling needed?</b></summary>

There are many more ready processes than CPUs. The scheduler decides which process runs next so the CPU stays busy, response is fair and quick, and throughput is high.

</details>

<details>
<summary><b>18. Define arrival, burst, completion, turnaround and waiting time.</b></summary>

Arrival time is when a process enters the ready queue; burst time is the CPU time it needs; completion time is when it finishes; turnaround time = completion - arrival; waiting time = turnaround - burst (time spent waiting in the ready queue).

</details>

<details>
<summary><b>19. What is the convoy effect?</b></summary>

One long process makes many short ones wait behind it in FCFS, so the average waiting time rises and the CPU and I/O devices are poorly used.

</details>

<details>
<summary><b>20. Main drawback of SJF (starvation)?</b></summary>

If short jobs keep arriving, a long job may wait forever and starve. SJF also needs to know or estimate burst times in advance.

</details>

<details>
<summary><b>21. Why does SJF minimise average waiting time?</b></summary>

Each job's burst adds to the waiting time of every job behind it. Putting the shortest jobs first minimises these added delays, which gives the smallest possible average waiting time among non-preemptive orders.

</details>

<details>
<summary><b>22. Preemptive vs non-preemptive?</b></summary>

In non-preemptive scheduling a process keeps the CPU until it finishes or blocks (FCFS, this lab's SJF). In preemptive scheduling the OS can take the CPU away, for example when a shorter or higher-priority process arrives or a time slice ends (Round Robin, SRTF).

</details>

### D. Storage and processes

<details>
<summary><b>23. What is a partition? A file system?</b></summary>

A partition is a section of a disk treated as a separate device (/dev/sda1). A file system (ext4, xfs, vfat) is the structure written onto it that organises files, directories and metadata.

</details>

<details>
<summary><b>24. Name three Linux file-system types.</b></summary>

ext4, xfs, btrfs (also vfat/FAT32, NTFS via ntfs-3g, tmpfs).

</details>

<details>
<summary><b>25. Why is a UUID better than /dev/sda1?</b></summary>

A UUID stays the same even when device names change (disks plugged in a different order), so mounts in /etc/fstab stay reliable.

</details>

<details>
<summary><b>26. What is mounting? A mount point?</b></summary>

Mounting attaches a file system to the directory tree so its files become accessible. The mount point is the directory where it is attached (for example /mnt/usb).

</details>

<details>
<summary><b>27. ro vs rw mounts?</b></summary>

ro is read-only: files can be read but not changed. rw is read-write. Some media (CDs, squashfs images) are ro, and a file system may be remounted ro after errors.

</details>

<details>
<summary><b>28. Process vs program? PID?</b></summary>

A program is a passive file on disk; a process is a running instance with its own memory, state and resources. The PID is the unique number the kernel gives each process.

</details>

<details>
<summary><b>29. Nice range; lower means higher or lower priority?</b></summary>

Nice values range from -20 to 19. Lower nice = higher priority. Only root may use negative values.

</details>

<details>
<summary><b>30. kill vs kill -9? Process states?</b></summary>

kill sends SIGTERM (15), a polite request that lets the process clean up. kill -9 sends SIGKILL, which cannot be caught and ends the process immediately without cleanup. Common states: R running/runnable, S sleeping, D uninterruptible sleep, T stopped, Z zombie.

</details>


Printable version: [`docs/task7_concept_answers.md`](docs/task7_concept_answers.md)

---

## ✅ Progress checklist

- [x] **Task 1**: workspace built and managed
- [x] **Task 2**: search, text processing and verification
- [x] **Task 3**: users, groups, permissions, ownership
- [x] **Task 4**: FCFS and SJF, Sets A, B, C (script-verified)
- [x] **Task 5**: disks, file systems, mounts (+ loop-file challenge)
- [x] **Task 6**: process monitoring, nice, renice, kill
- [x] **Task 7**: 30 concept answers
- [x] **Section 9**: self-assessment completed

| Area | Tasks 1-2 | Task 3 | Task 4 | Tasks 5-6 | Task 7 |
|---|:--:|:--:|:--:|:--:|:--:|
| Syntax | ⭐⭐⭐ | ⭐⭐⭐ | n/a | ⭐⭐⭐ | n/a |
| Correctness | ⭐⭐⭐ | ⭐⭐⭐ | ⭐⭐⭐ | ⭐⭐⭐ | ⭐⭐⭐ |
| Logic | ⭐⭐⭐ | ⭐⭐⭐ | ⭐⭐⭐ | ⭐⭐⭐ | ⭐⭐⭐ |
| Completeness | ⭐⭐⭐ | ⭐⭐⭐ | ⭐⭐⭐ | ⭐⭐⭐ | ⭐⭐⭐ |
| Understanding | ⭐⭐⭐ | ⭐⭐⭐ | ⭐⭐⭐ | ⭐⭐⭐ | ⭐⭐⭐ |

## 📂 Repository structure

```text
.
├── README.md
├── requirements.md
├── report/
│   ├── OS_Lab_Rubab_Waheed_242201041.pdf    # full submission (cover, screenshots, solutions)
│   └── OS_Lab_Rubab_Waheed_242201041.txt    # same report as plain text
├── scripts/
│   ├── task1_task2_workspace.sh
│   ├── task3_users_permissions.sh
│   ├── task5_disks_mounts.sh
│   └── task6_processes.sh
├── task4_scheduling/
│   └── scheduler.py                          # FCFS + non-preemptive SJF calculator
├── docs/
│   ├── task4_scheduling_solutions.md
│   ├── task7_concept_answers.md
│   ├── gantt_set_a.png · gantt_set_b.png · gantt_set_c.png
│   └── institute_banner.png
├── logs/                                     # real command output per task
└── screenshots/                              # 35 terminal captures, named by sub-task
```

📄 **Full report:** [PDF](report/OS_Lab_Rubab_Waheed_242201041.pdf) · [Plain text](report/OS_Lab_Rubab_Waheed_242201041.txt)

## 🔒 Safety
Scripts only create files in their own working directory, only **inspect** disks (the Task 5 loop demo uses a file, never a real disk), and only `renice` / `kill` processes they start themselves.

## ❓ FAQ


<details>
<summary><b>Why does the output show `root` and no `sudo`?</b></summary>

The commands were run as root on a cloud Linux virtual machine. As a normal user, put `sudo` before `groupadd`, `usermod` and `chgrp` (the Task 3 script does this automatically).

</details>

<details>
<summary><b>Why is the UUID from an image file and not a real partition?</b></summary>

The VM's virtual disks (`vda`, `vdb` …) carry no UUID or label, so `blkid` prints nothing for them. A real 50 MB ext4 image was created to show a genuine UUID, label and file-system type.

</details>

<details>
<summary><b>`tree` is missing on my machine. What now?</b></summary>

Install it with `sudo apt install tree`, or use `find Project_Hub | sort` or `ls -R Project_Hub`. The scripts fall back to `find` automatically.

</details>

<details>
<summary><b>Which user should I use for Task 3?</b></summary>

The scripts use `nobody` as the existing user. Replace it with the user your instructor names: `bash scripts/task3_users_permissions.sh ./os_lab_workspace <user>`.

</details>


---

<p align="center">
  <b>Rubab Waheed</b> · 242201041 · BSCS-5-A<br>
  Institute of Space Technology, KICSIT, Kahuta Campus<br>
  <sub>Submitted to Sir Uzair Hassan · Operating Systems (Lab) · 18 December 2026</sub><br><br>
  <a href="#readme">⬆ Back to top</a>
</p>
