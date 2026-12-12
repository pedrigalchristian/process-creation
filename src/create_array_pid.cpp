// create_array_pid.cpp
//
// Fork 5 child processes. Each child prints its number and PID and exits;
// the parent waits for all of them, then reports that they finished.
//
// Build: c++ -o create_array_pid create_array_pid.cpp
//
// Author: Christian Pedrigal

#include <iostream>
#include <unistd.h> // For fork() and getpid()
#include <sys/types.h> // For pid_t type

// Create the children, then reap them.
int main() {
    const int num_processes = 5; // Number of processes to create
    
    for (int i = 0; i < num_processes; ++i) {
        pid_t pid = fork(); // Create a child process
        
        if (pid == -1) {
            // Fork failed
            std::cerr << "Fork failed!\n";
            return 1;
        } else if (pid == 0) {
            // Child process
            std::cout << "Child process " << i+1 << ", PID: " << getpid() << std::endl;
            return 0; // Terminate child process
        } else {
            // Parent process
            // Continue to create more child processes
        }
    }
    
    // Parent process waits for all child processes to terminate
    for (int i = 0; i < num_processes; ++i) {
        wait(NULL); // Wait for any child process to terminate
    }
    
    std::cout << "All child processes terminated.\n";
    
    return 0;
}
