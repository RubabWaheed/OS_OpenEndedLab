#!/usr/bin/env bash
# Task 1 (workspace) and Task 2 (search/verification).
# Usage: bash task1_task2_workspace.sh [work_dir]   (default: ./os_lab_workspace)
set -u
WORK="${1:-./os_lab_workspace}"
mkdir -p "$WORK" && cd "$WORK" || exit 1
run() { echo; echo "\$ $*"; eval "$*" 2>&1; }

echo "### TASK 1"
rm -rf Project_Hub
run pwd
run ls -la
run mkdir -p Project_Hub/Design Project_Hub/Backend Project_Hub/Testing Project_Hub/Docs
run "echo -e 'Login page wireframe\nDashboard wireframe\nSettings page wireframe' > Project_Hub/Design/wireframes.txt"
cat > Project_Hub/Backend/api_notes.txt <<'X'
GET /api/users returns list of users
POST /api/login authenticates a user via api token
DELETE /api/users/{id} removes a user
X
run "printf '%s\n' 'test case 1: valid login' 'test case 2: invalid password' 'test case 3: empty form' > Project_Hub/Testing/test_cases.txt"
run "printf 'Project Hub README\nOwner: Dev Team\nStatus: Active\n' > Project_Hub/Docs/readme.txt"
run cat Project_Hub/Backend/api_notes.txt
run "echo 'PUT /api/users/{id} updates a user' >> Project_Hub/Backend/api_notes.txt"
run cat Project_Hub/Backend/api_notes.txt
run cp Project_Hub/Design/wireframes.txt Project_Hub/Docs/
run cp Project_Hub/Testing/test_cases.txt Project_Hub/Testing/test_cases.txt.bak
run mv Project_Hub/Docs/wireframes.txt Project_Hub/Testing/
run mv Project_Hub/Docs/readme.txt Project_Hub/Docs/project_readme.txt
run "find Project_Hub -name '*.txt'"
run wc -l -w -c Project_Hub/Backend/api_notes.txt

echo; echo "### TASK 2"
run "grep -rn -i 'api' Project_Hub --include='*.txt'"
run "grep -r -H -i 'test' Project_Hub --include='*.txt'"
run head -n 4 Project_Hub/Backend/api_notes.txt
run tail -n 2 Project_Hub/Backend/api_notes.txt
run touch Project_Hub/Docs/empty_notes.txt
run "find Project_Hub -type f -empty"
run "find Project_Hub -type f -printf '%s %p\n' | sort -rn | head -n 1"
if command -v tree >/dev/null 2>&1; then run tree Project_Hub; else run "find Project_Hub | sort"; fi
