#!/usr/bin/env python3
#
#   Prints out 2^n processes with associative PID
# 
#   Author: Christian Pedrigal
#   Email: cpedrigal@scu.edu
#   Version: v0.0.1
#   Date: 4/27/2024
"""Start 2**n processes with ``multiprocessing`` and have each print its PID.

Usage::

    python3 create_array_pid.py -n 3   # starts 8 processes
"""

import argparse
import multiprocessing as mp
import os
import time

# User Input processes flags
def parse_args():
    """Parse ``-n/--number``, the power of two of processes to start."""
    parser = argparse.ArgumentParser()
    parser.add_argument("--number", "-n", type=int, required=True, help="A flag")
    args = parser.parse_args()
    
    # Check if number of correct arguments
    assert len(vars(args)) == 1, "Usage: -n <number>"

    return parser.parse_args()


# Simple Exponential Function
def twoExponential(n: int) -> int:
    """Return 2 to the power ``n``."""
    return 2**n

# Print PID function
def print_pid(ind: int) -> None:
    """Child task: print this process's index and PID."""
    print(f"I am process {ind} with PID {os.getpid()}")

if __name__ == "__main__":

    # Accept User Input
    args = parse_args()
    
    # Create empty list of processes
    processes = list()

    for i in range(1, twoExponential(args.number) + 1):
         
        # Create a Process with a "target" task
        p = mp.Process(target=print_pid, args=(i,))

        # Add to list
        processes.append(p)

        # Delay for readability
        time.sleep(0.5)

        # Start Process
        p.start()
    
    # Terminate all processes once finished
    for p in processes:
        p.join()
