# process-creation

Three small programs, written for an operating systems course, that create
many processes and print each one's process ID (PID). The same exercise is
done in C++, Python, and Bash to compare how each language starts
processes.

| File | Language | How processes are created |
|---|---|---|
| `src/create_array_pid.cpp` | C++ | `fork()` 5 children; the parent `wait()`s for each |
| `src/create_array_pid.py` | Python | `multiprocessing.Process`, 2^n processes |
| `src/create_array_pid.sh` | Bash | 2^n background `sleep` jobs (`$!` gives the PID) |

## Run

```bash
# C++
c++ -o build/create_array_pid src/create_array_pid.cpp
./build/create_array_pid

# Python: 2^3 = 8 processes
python3 src/create_array_pid.py -n 3

# Bash: 2^3 = 8 processes (one per second)
./src/create_array_pid.sh 3
```

Example output:

```
I am process 1 with PID 5204
I am process 2 with PID 5209
...
```

## Known issues

- The C++ program calls `wait()` without including `<sys/wait.h>`; some
  compilers require that include.
- The Bash script passes `-q` to `kill`, which the shell's built-in `kill`
  does not accept, so it prints an error. The processes still exit on their
  own after two seconds.

## Author

Christian Pedrigal
