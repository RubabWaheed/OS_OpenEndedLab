# Task 4: CPU Scheduling (FCFS and Non-Preemptive SJF)

Formulas: `TAT = CT - Arrival`, `WT = TAT - Burst`, averages = sum / n. Results are produced by [`task4_scheduling/scheduler.py`](../task4_scheduling/scheduler.py).

## Practice Set A

| Process | Arrival | Burst |
|---|---|---|
| P1 | 0 | 6 |
| P2 | 2 | 4 |
| P3 | 3 | 1 |
| P4 | 5 | 7 |
| P5 | 6 | 2 |
| P6 | 8 | 3 |

### FCFS

Order: P1 → P2 → P3 → P4 → P5 → P6

Gantt: `| P1 (0-6)  | P2 (6-10)  | P3 (10-11)  | P4 (11-18)  | P5 (18-20)  | P6 (20-23) |`

| Process | Arrival | Burst | Start | Completion | Turnaround | Waiting |
|---|---|---|---|---|---|---|
| P1 | 0 | 6 | 0 | 6 | 6 | 0 |
| P2 | 2 | 4 | 6 | 10 | 8 | 4 |
| P3 | 3 | 1 | 10 | 11 | 8 | 7 |
| P4 | 5 | 7 | 11 | 18 | 13 | 6 |
| P5 | 6 | 2 | 18 | 20 | 14 | 12 |
| P6 | 8 | 3 | 20 | 23 | 15 | 12 |
| **Average** | | | | | **10.67** | **6.83** |

Scheduling decisions:

- t=0: pick P1 (earliest arrival among ['P1'])
- t=6: pick P2 (earliest arrival among ['P2', 'P3', 'P4', 'P5'])
- t=10: pick P3 (earliest arrival among ['P3', 'P4', 'P5', 'P6'])
- t=11: pick P4 (earliest arrival among ['P4', 'P5', 'P6'])
- t=18: pick P5 (earliest arrival among ['P5', 'P6'])
- t=20: pick P6 (earliest arrival among ['P6'])

### Non-preemptive SJF

Order: P1 → P3 → P5 → P6 → P2 → P4

Gantt: `| P1 (0-6)  | P3 (6-7)  | P5 (7-9)  | P6 (9-12)  | P2 (12-16)  | P4 (16-23) |`

| Process | Arrival | Burst | Start | Completion | Turnaround | Waiting |
|---|---|---|---|---|---|---|
| P1 | 0 | 6 | 0 | 6 | 6 | 0 |
| P2 | 2 | 4 | 12 | 16 | 14 | 10 |
| P3 | 3 | 1 | 6 | 7 | 4 | 3 |
| P4 | 5 | 7 | 16 | 23 | 18 | 11 |
| P5 | 6 | 2 | 7 | 9 | 3 | 1 |
| P6 | 8 | 3 | 9 | 12 | 4 | 1 |
| **Average** | | | | | **8.17** | **4.33** |

Scheduling decisions:

- t=0: available ['P1(bt=6)'] -> pick P1 (smallest burst = 6)
- t=6: available ['P2(bt=4)', 'P3(bt=1)', 'P4(bt=7)', 'P5(bt=2)'] -> pick P3 (smallest burst = 1)
- t=7: available ['P2(bt=4)', 'P4(bt=7)', 'P5(bt=2)'] -> pick P5 (smallest burst = 2)
- t=9: available ['P2(bt=4)', 'P4(bt=7)', 'P6(bt=3)'] -> pick P6 (smallest burst = 3)
- t=12: available ['P2(bt=4)', 'P4(bt=7)'] -> pick P2 (smallest burst = 4)
- t=16: available ['P4(bt=7)'] -> pick P4 (smallest burst = 7)

**Comparison:** average WT FCFS 6.83 vs SJF 4.33 (difference **2.50**); average TAT FCFS 10.67 vs SJF 8.17. SJF is better.

## Practice Set B

| Process | Arrival | Burst |
|---|---|---|
| P1 | 0 | 7 |
| P2 | 1 | 3 |
| P3 | 2 | 4 |
| P4 | 4 | 1 |
| P5 | 5 | 5 |

### FCFS

Order: P1 → P2 → P3 → P4 → P5

Gantt: `| P1 (0-7)  | P2 (7-10)  | P3 (10-14)  | P4 (14-15)  | P5 (15-20) |`

| Process | Arrival | Burst | Start | Completion | Turnaround | Waiting |
|---|---|---|---|---|---|---|
| P1 | 0 | 7 | 0 | 7 | 7 | 0 |
| P2 | 1 | 3 | 7 | 10 | 9 | 6 |
| P3 | 2 | 4 | 10 | 14 | 12 | 8 |
| P4 | 4 | 1 | 14 | 15 | 11 | 10 |
| P5 | 5 | 5 | 15 | 20 | 15 | 10 |
| **Average** | | | | | **10.80** | **6.80** |

Scheduling decisions:

- t=0: pick P1 (earliest arrival among ['P1'])
- t=7: pick P2 (earliest arrival among ['P2', 'P3', 'P4', 'P5'])
- t=10: pick P3 (earliest arrival among ['P3', 'P4', 'P5'])
- t=14: pick P4 (earliest arrival among ['P4', 'P5'])
- t=15: pick P5 (earliest arrival among ['P5'])

### Non-preemptive SJF

Order: P1 → P4 → P2 → P3 → P5

Gantt: `| P1 (0-7)  | P4 (7-8)  | P2 (8-11)  | P3 (11-15)  | P5 (15-20) |`

| Process | Arrival | Burst | Start | Completion | Turnaround | Waiting |
|---|---|---|---|---|---|---|
| P1 | 0 | 7 | 0 | 7 | 7 | 0 |
| P2 | 1 | 3 | 8 | 11 | 10 | 7 |
| P3 | 2 | 4 | 11 | 15 | 13 | 9 |
| P4 | 4 | 1 | 7 | 8 | 4 | 3 |
| P5 | 5 | 5 | 15 | 20 | 15 | 10 |
| **Average** | | | | | **9.80** | **5.80** |

Scheduling decisions:

- t=0: available ['P1(bt=7)'] -> pick P1 (smallest burst = 7)
- t=7: available ['P2(bt=3)', 'P3(bt=4)', 'P4(bt=1)', 'P5(bt=5)'] -> pick P4 (smallest burst = 1)
- t=8: available ['P2(bt=3)', 'P3(bt=4)', 'P5(bt=5)'] -> pick P2 (smallest burst = 3)
- t=11: available ['P3(bt=4)', 'P5(bt=5)'] -> pick P3 (smallest burst = 4)
- t=15: available ['P5(bt=5)'] -> pick P5 (smallest burst = 5)

**Comparison:** average WT FCFS 6.80 vs SJF 5.80 (difference **1.00**); average TAT FCFS 10.80 vs SJF 9.80. SJF is better.

## Practice Set C (own workload: idle start at t=3, P2 and P4 have the same burst)

| Process | Arrival | Burst |
|---|---|---|
| P1 | 3 | 5 |
| P2 | 4 | 2 |
| P3 | 5 | 4 |
| P4 | 6 | 2 |
| P5 | 9 | 1 |
| P6 | 10 | 3 |

### FCFS

Order: P1 → P2 → P3 → P4 → P5 → P6

Gantt: `| IDLE (0-3)  | P1 (3-8)  | P2 (8-10)  | P3 (10-14)  | P4 (14-16)  | P5 (16-17)  | P6 (17-20) |`

| Process | Arrival | Burst | Start | Completion | Turnaround | Waiting |
|---|---|---|---|---|---|---|
| P1 | 3 | 5 | 3 | 8 | 5 | 0 |
| P2 | 4 | 2 | 8 | 10 | 6 | 4 |
| P3 | 5 | 4 | 10 | 14 | 9 | 5 |
| P4 | 6 | 2 | 14 | 16 | 10 | 8 |
| P5 | 9 | 1 | 16 | 17 | 8 | 7 |
| P6 | 10 | 3 | 17 | 20 | 10 | 7 |
| **Average** | | | | | **8.00** | **5.17** |

Scheduling decisions:

- t=0: no process has arrived, CPU idle until t=3
- t=3: pick P1 (earliest arrival among ['P1'])
- t=8: pick P2 (earliest arrival among ['P2', 'P3', 'P4'])
- t=10: pick P3 (earliest arrival among ['P3', 'P4', 'P5', 'P6'])
- t=14: pick P4 (earliest arrival among ['P4', 'P5', 'P6'])
- t=16: pick P5 (earliest arrival among ['P5', 'P6'])
- t=17: pick P6 (earliest arrival among ['P6'])

### Non-preemptive SJF

Order: P1 → P2 → P5 → P4 → P6 → P3

Gantt: `| IDLE (0-3)  | P1 (3-8)  | P2 (8-10)  | P5 (10-11)  | P4 (11-13)  | P6 (13-16)  | P3 (16-20) |`

| Process | Arrival | Burst | Start | Completion | Turnaround | Waiting |
|---|---|---|---|---|---|---|
| P1 | 3 | 5 | 3 | 8 | 5 | 0 |
| P2 | 4 | 2 | 8 | 10 | 6 | 4 |
| P3 | 5 | 4 | 16 | 20 | 15 | 11 |
| P4 | 6 | 2 | 11 | 13 | 7 | 5 |
| P5 | 9 | 1 | 10 | 11 | 2 | 1 |
| P6 | 10 | 3 | 13 | 16 | 6 | 3 |
| **Average** | | | | | **6.83** | **4.00** |

Scheduling decisions:

- t=0: no process has arrived, CPU idle until t=3
- t=3: available ['P1(bt=5)'] -> pick P1 (smallest burst = 5)
- t=8: available ['P2(bt=2)', 'P3(bt=4)', 'P4(bt=2)'] -> pick P2 (smallest burst = 2)
- t=10: available ['P3(bt=4)', 'P4(bt=2)', 'P5(bt=1)', 'P6(bt=3)'] -> pick P5 (smallest burst = 1)
- t=11: available ['P3(bt=4)', 'P4(bt=2)', 'P6(bt=3)'] -> pick P4 (smallest burst = 2)
- t=13: available ['P3(bt=4)', 'P6(bt=3)'] -> pick P6 (smallest burst = 3)
- t=16: available ['P3(bt=4)'] -> pick P3 (smallest burst = 4)

**Comparison:** average WT FCFS 5.17 vs SJF 4.00 (difference **1.17**); average TAT FCFS 8.00 vs SJF 6.83. SJF is better.

## Set A answers

- FCFS: max turnaround **P6 (15)**, average WT = 41/6 = **6.83**.
- SJF: min waiting time **P1 (0)**, average WT = 26/6 = **4.33**.
- Difference in average WT = 6.83 − 4.33 = **2.50**.
- SJF is better on both average WT (4.33 vs 6.83) and average TAT (8.17 vs 10.67): short jobs P3, P5, P6 no longer wait behind long jobs; the cost is on P2 and P4 (WT 10 and 11 vs 4 and 6).
- SJF minimises average waiting time because every job's burst delays everyone behind it, so running short jobs first minimises total delay.
