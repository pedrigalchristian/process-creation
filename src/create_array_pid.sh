#!/usr/bin/env bash
#
#   Prints out 2^n processes with associative PID
#
#   Starts 2^n short background `sleep` processes one per second, printing
#   each one's index and PID, then sends it SIGQUIT.
# 
#   Author: Christian Pedrigal
#   Email: cpedrigal@scu.edu
#   Version: v0.0.1
#   Date: 4/25/2024

# Arguments
# $1 = number of processes

# Example implementation
# chmod a+x create_array_pid.sh <-- Allow user to run script in current directory
# ./create_array_pid.sh <-- Run script for just 1 process
#
#
# ./create_array_pid.sh 5 <-- Run script for 32 (2^5) processes
#
# I am process 1 with PID of 5204
# I am process 2 with PID of 5209
# I am process 3 with PID of 5211
# I am process 4 with PID of 5213
# I am process 5 with PID of 5215
# I am process 6 with PID of 5222
# I am process 7 with PID of 5225
# I am process 8 with PID of 5227

# Global Variables
declare WAIT_PROCESS_TIME=2

# User Input Handling
if [[ $# -eq 0 ]]; then
    num=0;
else
    num=$1
fi

# Get 2^n processes
declare exp_num=$(echo "2^${num}" | bc)

for (( i=1; i<$((exp_num+1)); i++)); do

    # Run background process
    sleep $WAIT_PROCESS_TIME &

    # Get PID of running process
    pid=$!

    # Print out nth process and its PID
    echo -e "I am process $i with PID of $pid"

    # Kill process and sending QUIT signal to process,
    # -q flag for quiet output
    kill -q -s QUIT ${pid};

    # Wait for 1 second
    sleep 1;

done