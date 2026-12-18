#!/usr/bin/env bash
# Task 3: users, groups, permissions, ownership. Needs the Project_Hub tree from task1_task2_workspace.sh.
# Usage: bash task3_users_permissions.sh [work_dir] [existing_user]   (user default: nobody)
# Runs sudo automatically when not root.
set -u
WORK="${1:-./os_lab_workspace}"; U="${2:-nobody}"
cd "$WORK" || exit 1
SUDO=""; [ "$(id -u)" -ne 0 ] && SUDO="sudo"
run() { echo; echo "\$ $*"; eval "$*" 2>&1; }

run id; run groups; run id root; run groups "$U"
getent group DevTeam >/dev/null || run $SUDO groupadd DevTeam
run $SUDO usermod -aG DevTeam "$U"
run getent group DevTeam
run id "$U"

run chmod 750 Project_Hub/Backend
run ls -ld Project_Hub/Backend
F=Project_Hub/Backend/api_notes.txt
for m in 600 644 400 755; do run chmod $m $F; run ls -l $F; run stat -c "'%a %A'" $F; done
run "ls -lR Project_Hub | grep -v '^total'"
run "find Project_Hub -type f -exec stat -c '%U:%G %n' {} +"
run $SUDO chgrp DevTeam Project_Hub/Docs/project_readme.txt
run ls -l Project_Hub/Docs/project_readme.txt
