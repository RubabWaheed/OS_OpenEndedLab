# Task 7: Concept Check (30 questions)

## A. Files and text

**1. Absolute vs relative path?**

An absolute path starts at the root (/home/user/Project_Hub/Docs) and means the same thing wherever you are. A relative path (Docs/readme.txt, ../Backend) is interpreted from the current working directory.

**2. cp vs mv?**

cp duplicates a file or directory (-r for directories) and leaves the original. mv moves it to a new location, or renames it when the destination is in the same directory; no second copy is created.

**3. > vs >>?**

>  overwrites a file (or creates it); >> appends and keeps the existing data.

**4. What do -l and -a do in ls?**

-l gives the long format (permissions, owner, group, size, date, name); -a shows all entries including hidden ones that start with a dot, plus . and ..

**5. What do wc -l, -w, -c count?**

-l counts lines, -w counts words and -c counts bytes (characters in plain ASCII text); -m counts characters.

**6. How does grep search many files? File name?**

grep -r searches a directory tree recursively, or you can give several files or a wildcard. Use -H to always print the file name (default with several files) and -n for line numbers; -l lists only matching file names.

**7. What makes a file hidden?**

Its name starts with a dot (.bashrc). ls hides it unless you use -a. It is only a naming convention, not a security feature.

**8. find vs grep?**

find searches for files by attributes (name, size, type, time, permissions) in the directory tree. grep searches for text patterns inside file contents.

## B. Users and permissions

**9. Primary vs supplementary group?**

The primary group is the default group given to files a user creates (one per user, stored in /etc/passwd). Supplementary groups are extra groups that grant additional access (listed in /etc/group).

**10. Which files store accounts and groups?**

/etc/passwd stores user accounts, /etc/shadow stores password hashes, /etc/group stores groups and their members.

**11. Why use sudo?**

sudo runs a single command with administrator (root) rights after checking the user is allowed, so you do not have to work as root all the time. It limits risk and logs what was done.

**12. Explain rwx for owner, group, others.**

Permissions come in three sets: owner (u), group (g) and others (o). Each set has r (read, 4), w (write, 2) and x (execute, 1). -rwxr-x--- means the owner can do everything, the group can read and execute, others have no access.

**13. Convert rw-r--r-- to octal and 750 to rwx.**

rw-r--r-- = 110 100 100 = 644. 750 = 7 5 0 = rwxr-x---.

**14. What does x mean on a directory?**

It lets you enter the directory (cd) and access items inside it by name. Without x, even readable files inside cannot be opened.

**15. chmod vs chown vs chgrp?**

chmod changes the permission bits, chown changes the owner (and optionally the group with user:group), chgrp changes only the group.

**16. Why is 777 dangerous?**

Everyone on the system can read, modify and execute the file, so any user or compromised program can change or replace it. Grant only the permissions that are needed.

## C. CPU scheduling

**17. Why is CPU scheduling needed?**

There are many more ready processes than CPUs. The scheduler decides which process runs next so the CPU stays busy, response is fair and quick, and throughput is high.

**18. Define arrival, burst, completion, turnaround and waiting time.**

Arrival time is when a process enters the ready queue; burst time is the CPU time it needs; completion time is when it finishes; turnaround time = completion - arrival; waiting time = turnaround - burst (time spent waiting in the ready queue).

**19. What is the convoy effect?**

One long process makes many short ones wait behind it in FCFS, so the average waiting time rises and the CPU and I/O devices are poorly used.

**20. Main drawback of SJF (starvation)?**

If short jobs keep arriving, a long job may wait forever and starve. SJF also needs to know or estimate burst times in advance.

**21. Why does SJF minimise average waiting time?**

Each job's burst adds to the waiting time of every job behind it. Putting the shortest jobs first minimises these added delays, which gives the smallest possible average waiting time among non-preemptive orders.

**22. Preemptive vs non-preemptive?**

In non-preemptive scheduling a process keeps the CPU until it finishes or blocks (FCFS, this lab's SJF). In preemptive scheduling the OS can take the CPU away, for example when a shorter or higher-priority process arrives or a time slice ends (Round Robin, SRTF).

## D. Storage and processes

**23. What is a partition? A file system?**

A partition is a section of a disk treated as a separate device (/dev/sda1). A file system (ext4, xfs, vfat) is the structure written onto it that organises files, directories and metadata.

**24. Name three Linux file-system types.**

ext4, xfs, btrfs (also vfat/FAT32, NTFS via ntfs-3g, tmpfs).

**25. Why is a UUID better than /dev/sda1?**

A UUID stays the same even when device names change (disks plugged in a different order), so mounts in /etc/fstab stay reliable.

**26. What is mounting? A mount point?**

Mounting attaches a file system to the directory tree so its files become accessible. The mount point is the directory where it is attached (for example /mnt/usb).

**27. ro vs rw mounts?**

ro is read-only: files can be read but not changed. rw is read-write. Some media (CDs, squashfs images) are ro, and a file system may be remounted ro after errors.

**28. Process vs program? PID?**

A program is a passive file on disk; a process is a running instance with its own memory, state and resources. The PID is the unique number the kernel gives each process.

**29. Nice range; lower means higher or lower priority?**

Nice values range from -20 to 19. Lower nice = higher priority. Only root may use negative values.

**30. kill vs kill -9? Process states?**

kill sends SIGTERM (15), a polite request that lets the process clean up. kill -9 sends SIGKILL, which cannot be caught and ends the process immediately without cleanup. Common states: R running/runnable, S sleeping, D uninterruptible sleep, T stopped, Z zombie.
