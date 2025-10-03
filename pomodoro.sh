#!/bin/bash

minutes() {
  local seconds=60
  echo $(($1 * seconds))
}

format_time() {
  local minutes=$(($1 / 60))
  local seconds=$(($1 % 60))
  if [[ $minutes -gt 0 ]]; then
    printf "%dm" $minutes
  fi
  if [[ $seconds -gt 0 || $minutes -eq 0 ]]; then
    printf "%ds" $seconds
  fi
}

bar() {
  local duration=$1
  local bar="##################################################"
  local len=${#bar}

  for ((i = 0; i < duration; i++)); do
    local percent=$((i * 100 / duration))
    local filled=$((percent * len / 100))
    local current=$(format_time $i)
    local total=$(format_time $duration)
    printf "\r\e[K[%-${len}s] %s/%s" "${bar:0:$filled}" $current $total
    sleep 1
  done

  printf "\r\e[K[${bar}] 100%%\n"
  if command -v notify-send >/dev/null 2>&1; then
    notify-send "Pomodoro" "Timer ended"
  fi
  read -p "$2"
}

pomodoro() {
  bar $(minutes $1) "Get ready to relax! Press Enter to start..."
}

relax() {
  bar $(minutes $1) "Get ready to focus! Press Enter to start..."
}

trap 'echo -e "\nHave a great day!"; exit 0' INT

STUDY_TIME=25
BREAK_TIME=5

while [[ $# -gt 0 ]]; do
  case $1 in
  -s | --study)
    STUDY_TIME="$2"
    shift 2
    ;;
  -b | --break)
    BREAK_TIME="$2"
    shift 2
    ;;
  -h | --help)
    echo "Usage: $0 [-s STUDY_MINUTES] [-b BREAK_MINUTES]"
    echo "  -s, --study  Study time in minutes (default: 25)"
    echo "  -b, --break  Break time in minutes (default: 5)"
    exit 0
    ;;
  *)
    echo "Unknown option: $1"
    exit 1
    ;;
  esac
done

while true; do
  pomodoro $STUDY_TIME
  relax $BREAK_TIME
done
