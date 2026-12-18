<p align="center">
  <img src="docs/institute_banner.png" alt="Institute of Space Technology, KICSIT, Kahuta Campus" width="640">
</p>

# Operating Systems Lab: Open-Ended Practice Lab

**Linux Administration, CPU Scheduling and Process Management**

| | |
|---|---|
| **Name** | Rubab Waheed |
| **Registration No.** | 242201041 |
| **Class** | BSCS-5-A |
| **Subject** | Operating Systems (Lab) |
| **Submitted to** | Sir Uzair Hassan |
| **Institute** | Institute of Space Technology, KICSIT, Kahuta Campus |
| **Date** | 18 December 2026 |

---

## Overview

This repository contains my completed solutions for the Operating Systems open-ended practice lab. Every Linux command was executed and its real output is saved as logs and terminal-style screenshots. The CPU-scheduling task was solved step by step and verified with a Python script.

| Task | Topic | Where to look |
|---|---|---|
| 1 | Building and managing a directory workspace | `scripts/task1_task2_workspace.sh`, `logs/task1_workspace.log` |
| 2 | Searching, text processing and verification | `scripts/task1_task2_workspace.sh`, `logs/task2_search.log` |
| 3 | Users, groups, permissions and ownership | `scripts/task3_users_permissions.sh`, `logs/task3_permissions.log` |
| 4 | CPU scheduling: FCFS and non-preemptive SJF | `task4_scheduling/scheduler.py`, `docs/task4_scheduling_solutions.md` |
| 5 | Disks, partitions, file systems and mounts | `scripts/task5_disks_mounts.sh`, `logs/task5_*.log` |
| 6 | Process monitoring and priority control | `scripts/task6_processes.sh`, `logs/task6_*.log` |
| 7 | Concept check (30 questions) | `docs/task7_concept_answers.md` |
| 9 | Self-assessment | in the full report |

## Repository structure

```
.
├── README.md
├── requirements.md
├── report/
│   ├── OS_Lab_Rubab_Waheed_242201041.pdf   # full submission report (cover page, screenshots, solutions)
│   └── OS_Lab_Rubab_Waheed_242201041.txt   # same report in plain text
├── scripts/
│   ├── task1_task2_workspace.sh
│   ├── task3_users_permissions.sh
│   ├── task5_disks_mounts.sh
│   └── task6_processes.sh
├── task4_scheduling/
│   └── scheduler.py                         # FCFS + non-preemptive SJF calculator
├── docs/
│   ├── task4_scheduling_solutions.md        # Sets A, B, C: tables, Gantt charts, decisions
│   ├── task7_concept_answers.md             # all 30 concept answers
│   └── institute_banner.png
├── logs/                                    # real command output for each task
└── screenshots/                             # terminal-style captures, numbered in report order
```

## How to run

Everything runs on any Linux system (Ubuntu, Fedora, Kali, WSL). See [requirements.md](requirements.md).

```bash
git clone https://github.com/<your-username>/os-lab-rubab-waheed-242201041.git
cd os-lab-rubab-waheed-242201041

# Tasks 1 and 2: creates ./os_lab_workspace/Project_Hub and runs every step
bash scripts/task1_task2_workspace.sh

# Task 3: groups and permissions (uses sudo when not root; optional 2nd argument = existing user)
bash scripts/task3_users_permissions.sh ./os_lab_workspace nobody

# Task 5: inspection only; add --loop-demo for the loop-file mount challenge (VM only, needs sudo)
bash scripts/task5_disks_mounts.sh

# Task 6: starts and kills its own sleep processes only
bash scripts/task6_processes.sh

# Task 4: prints schedules and writes sched.json
cd task4_scheduling && python3 scheduler.py
```

Tip: capture a log like the lab asks with `script task1.log`, or redirect: `bash scripts/task6_processes.sh | tee task6.log`.

## Task 4 results (Set A)

| Algorithm | Order | Average WT | Average TAT |
|---|---|---|---|
| FCFS | P1 → P2 → P3 → P4 → P5 → P6 | 6.83 | 10.67 |
| Non-preemptive SJF | P1 → P3 → P5 → P6 → P2 → P4 | 4.33 | 8.17 |

Difference in average waiting time: **2.50**. SJF is better on both measures. Full tables and Gantt charts for Sets A, B and C are in [`docs/task4_scheduling_solutions.md`](docs/task4_scheduling_solutions.md).

## Environment notes

- Commands were run as **root** on a cloud Linux virtual machine, so `sudo` was not needed and file owners show `root`.
- The VM's virtual disks have no UUID or label, so a real 50 MB ext4 image file was used for the UUID, label and loop-mount parts of Task 5.
- `tree` was not installed, so `find` and `ls -R` were used for the directory structure.
- Mount entries that belong to the hosting platform were removed from the saved logs.
- Task 3 uses the user `nobody` as the "existing user"; replace it with the user your instructor names.

## Safety

Scripts only create files in their own working directory, only inspect disks (Task 5 loop demo uses a file, never a real disk), and only `renice`/`kill` processes they start themselves.
