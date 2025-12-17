#include <iostream>
#include <vector>
#include <queue>
#include <algorithm>

using namespace std;

struct Process {
    int pid;
    int arrivalTime;
    int burstTime;
    int remainingTime;
    int completionTime;
    int waitingTime;
    int turnaroundTime;
};

int main() {
    int n, timeQuantum;

    cout << "Enter number of processes: ";
    cin >> n;

    vector<Process> processes(n);

    // Assigns process IDs (P1, P2, ...)
    // Reads arrival & burst times.
    // Initially, remaining time = full burst time.
    for (int i = 0; i < n; i++) {
        processes[i].pid = i + 1;
        cout << "Enter arrival time of P" << i + 1 << ": ";
        cin >> processes[i].arrivalTime;
        cout << "Enter burst time of P" << i + 1 << ": ";
        cin >> processes[i].burstTime;
        processes[i].remainingTime = processes[i].burstTime;
    }

    cout << "Enter Time Quantum: ";
    cin >> timeQuantum;

    // Sort processes by **arrival time**
    sort(processes.begin(), processes.end(),
         [](Process a, Process b) {
             return a.arrivalTime < b.arrivalTime;
         });

    // Ready Queue and Control Variables
    queue<int> readyQueue;
    int currentTime = 0;
    int completed = 0;
    int index = 0;

    cout << "\nGantt Chart:\n";

    // Main Scheduling Loop
    // Loop continues until all processes finish execution.
    while (completed < n) {

        // Add processes that have arrived
        // First Condition:
        // Index:     0   1   2   3
        // Process:  P1  P2  P3  P4
        // index < n   →   2 < 4   →   true
        //                 4 < 4   →   false

        // Second Condition:
        // The process has arrived and is ready to compete for the CPU
        while (index < n && processes[index].arrivalTime <= currentTime) {
            readyQueue.push(index);
            index++;
        }

        // If no process is ready:
        // CPU stays idle
        // Time advances by 1 unit
        if (readyQueue.empty()) {
            currentTime++;
            continue;
        }

        // Selects the first process in queue
        // This ensures fairness
        int i = readyQueue.front();
        readyQueue.pop();

        // Gantt Chart Output
        // Prints which process is executing.
        cout << "| P" << processes[i].pid << " ";

        // Execute Process
        // Process runs either:
        // - full quantum,
        // - or until it finishes
        int execTime = min(timeQuantum, processes[i].remainingTime);
        // Updates remaining time and system clock.
        processes[i].remainingTime -= execTime;
        currentTime += execTime;

        // Add newly arrived processes **during execution**
        while (index < n && processes[index].arrivalTime <= currentTime) {
            readyQueue.push(index);
            index++;
        }

        // Preemption or Completion
        // If process still needs CPU:
        // - Process is preempted and placed back in queue.
        if (processes[i].remainingTime > 0) {
            readyQueue.push(i);
        } 
        
        // If process finishes
        // Calculate metrics:
        // - completionTime
        // - turnaroundTime
        // - waitingTime
        // Increment completed count
        else {
            processes[i].completionTime = currentTime;
            processes[i].turnaroundTime = processes[i].completionTime - processes[i].arrivalTime;
            processes[i].waitingTime = processes[i].turnaroundTime - processes[i].burstTime;
            completed++;
        }
    }

    cout << "|\n\n";

    double avgWT = 0, avgTAT = 0;

    // Printing Results
    cout << "PID\tAT\tBT\tCT\tWT\tTAT\n";
    for (Process &p : processes) {
        cout << "P" << p.pid << "\t"
             << p.arrivalTime << "\t"
             << p.burstTime << "\t"
             << p.completionTime << "\t"
             << p.waitingTime << "\t"
             << p.turnaroundTime << "\n";

        avgWT += p.waitingTime;
        avgTAT += p.turnaroundTime;
    }

    // Final Output
    cout << "\nAverage Waiting Time = " << avgWT / n;
    cout << "\nAverage Turnaround Time = " << avgTAT / n << endl;

    return 0;
}
