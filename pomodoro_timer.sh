#!/bin/bash

# Default timers
TIMER=${1:-25}
SHORT_BREAK=${2:-5}
LONG_BREAK=${3:-15}
POMODOROS_UNTIL_LONG_BREAK=4


# Colors
RED='\033[0;31m'
YELLOW='\033[0;33m'
GREEN='\033[0;32m'
BLUE='\033[0;34m'
NC='\033[0m'

pomodoro_count=0

welcome_message() {
	echo -e "${BLUE}****************************************${NC}"
	echo -e "${BLUE}Pomodoro Timer Started${NC}"
	echo -e "Timer: ${TIMER} minutes"
	echo -e "Short break: ${SHORT_BREAK} minutes"
	echo -e "Long break: ${LONG_BREAK} minutes"
	echo -e "${BLUE}****************************************${NC}"

}

display_time() {
	local total_seconds=$1
	local minutes=$((total_seconds / 60))
	local seconds=$((total_seconds % 60))
	printf "%02d:%02d" $minutes $seconds
}

run_timer() {
	local duration=$1
	local label=$2
	local color=$3

	echo -e "${color}Starting: ${label} (${duration} minutes)${NC}"

	local total_seconds=$((duration * 60))
	for ((i=total_seconds; i>0; i--)); do
		echo -ne "\r${color}${label}: $(display_time $i)${NC}"
		sleep 1
	done

	echo -e "\n${color}${label} completed!${NC}"

	echo -e "\a"
}

welcome_message

while true; do
	((pomodoro_count++))

	run_timer $TIMER "Current Pomodoro #${pomodoro_count}" "$RED"

	if (( pomodoro_count % POMODOROS_UNTIL_LONG_BREAK == 0 )); then
		echo -e "\n${GREEN}Time for a long break!${NC}\n"
		run_timer $LONG_BREAK "Long Break" "$GREEN"
	else
		echo -e "\n${YELLOW}Time for a short break!${NC}\n"
		run_timer $SHORT_BREAK "Short Break" "$YELLOW"
	fi

	echo -e "\n${BLUE}Continue? (y/n, default: y):${NC} "
	read -t 10 -n 1 response
	echo

	if [[ "$response" == "n" || "$response" == "N" ]]; then
		echo -e "${BLUE}Pomodoro session ended. Completed ${pomodoro_count} pomodoro(s)!${NC}"
		exit 0
	fi

	echo -e "${BLUE}****************************************${NC}"
done
