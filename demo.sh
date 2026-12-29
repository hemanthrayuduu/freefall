#!/bin/bash
# Types each command, then really runs it. MAIN, FIX: checkouts. PY: python with the dev deps.
say() { printf '\n\033[1;36m# %s\033[0m\n' "$1"; sleep 1.6; }
run() { printf '\033[1;32m$\033[0m '; for ((i=0;i<${#1};i++)); do printf '%s' "${1:$i:1}"; sleep 0.012; done; echo; sleep 0.5; eval "$1"; sleep "${2:-2}"; }
python() { "$PY" "$@"; }
export PYTHONPATH=src:tests PYTHONDONTWRITEBYTECODE=1
cd "$DEMO"
say "A bulleted list as macOS writes it in plain text: every line is TAB, bullet, TAB"
run "textutil -convert txt -stdout list.html | tee pasted.txt | sed \$'s/\\t/<TAB>/g'"
printf '  1. Open Notes\n  2. Open Calendar\n  3. Open Mail\n' > numbered.txt
say "The same three tasks as an indented numbered list"
run "cat numbered.txt"
say "BEFORE: main (07f9462). The real server in dry-run, text trimmed as the Mac app does"
cd "$MAIN"
run "python \$DEMO/pasted_list.py < \$DEMO/pasted.txt 2>/dev/null"
run "python \$DEMO/pasted_list.py < \$DEMO/numbered.txt 2>/dev/null" 3
say "AFTER: this branch. Same input, same script"
cd "$FIX"
run "python \$DEMO/pasted_list.py < \$DEMO/pasted.txt 2>/dev/null"
run "python \$DEMO/pasted_list.py < \$DEMO/numbered.txt 2>/dev/null" 3
say "The tests: this branch's test file on main's source, then on this branch"
cd "$MAIN"
run "python -m pytest -p no:cacheprovider --tb=no -r f tests/test_task_list.py | cut -c1-118" 4
cd "$FIX"
run "python -m pytest -p no:cacheprovider --tb=short tests/test_task_list.py" 4
