#!/usr/bin/env bash
# Task 6: process monitoring and priority. Only touches processes it creates itself.
run() { echo; echo "\$ $*"; eval "$*" 2>&1; }
run "ps -ef | head -n 8"
run "ps -eo pid,pmem,rss,comm --sort=-%mem | head -n 4"
sleep 600 & P=$!
run ps -o pid,pri,ni,cmd -p $P
run renice -n 10 -p $P
run ps -o pid,pri,ni,cmd -p $P
run kill $P; sleep 0.5
run "ps -p $P || echo 'process $P no longer running'"
run "pgrep -x sleep || echo 'pgrep: no sleep processes'"
nice -n 0 sleep 600 & A=$!
nice -n 15 sleep 601 & B=$!
run ps -o pid,pri,ni,cmd -p $A,$B
kill $A $B 2>/dev/null; wait 2>/dev/null
