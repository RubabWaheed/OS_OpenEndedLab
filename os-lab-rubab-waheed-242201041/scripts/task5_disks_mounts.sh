#!/usr/bin/env bash
# Task 5: inspection only. Optional: --loop-demo runs the loop-file mount challenge (needs root, VM only).
run() { echo; echo "\$ $*"; eval "$*" 2>&1; }
run lsblk; run lsblk -f; run "blkid 2>&1 || true"
run "lsblk -o NAME,UUID,FSTYPE,SIZE,MOUNTPOINT"
run "findmnt -o SOURCE,TARGET,FSTYPE,OPTIONS"
run df -h
run "df -h | tail -n +2 | sort -k5 -rn | head -n 3"
run "findmnt -rno SOURCE,TARGET"
run "findmnt -o TARGET,SOURCE,FSTYPE,OPTIONS /"
run "grep ' / ' /proc/mounts"
if [ "${1:-}" = "--loop-demo" ]; then
  D="$(mktemp -d)"; cd "$D"
  run dd if=/dev/zero of=disk.img bs=1M count=50 status=none
  run mkfs.ext4 -q -F -L LABDISK disk.img
  run blkid disk.img
  LOOP="$(sudo losetup -f --show disk.img)"; echo "loop device: $LOOP"
  mkdir mnt_demo
  run sudo mount "$LOOP" mnt_demo
  run df -h mnt_demo; run findmnt mnt_demo
  run sudo umount mnt_demo
  run sudo losetup -d "$LOOP"
  cd / && rm -rf "$D"
fi
