# Operating Systems Course Projects

## 📌 Repository Overview
This repository contains practical projects developed for the **Operating Systems** course at the **Master’s Degree** level. The projects demonstrate core OS concepts including process scheduling algorithms and system resource management via shell scripting.

### 📁 Projects Included
1.  **Round Robin CPU Scheduling Simulation** (C++)
2.  **System Resource Report Generator** (Bash Scripting) - *Bonus Project*

---

## 👥 Team Information
**Team Name:** Fantastic 4  
**Course:** Operating Systems  
**Level:** Master’s Students (Dec 2025)

**Members:**
- Fares Hazem Mohamed Shalaby
- Ahmed Mohamed Eid Hussein
- Ziad Mohamed Ibrahim Mohamed Mostafa
- Ebtisam Hassan Ghanem El-Halwany

---

# Project 1: Round Robin CPU Scheduling

## 🎯 Overview
This project simulates the **Round Robin (RR) CPU Scheduling Algorithm**. It ensures fairness among processes by assigning a fixed time quantum to each, preventing starvation and ensuring efficient multitasking handling.

### ⚙️ Algorithm Characteristics
- **Type:** Preemptive Scheduling.
- **Mechanism:** Uses a Ready Queue (FIFO) and a fixed Time Quantum.
- **Goal:** To minimize response time and ensure fair CPU allocation.

## 🧠 Implementation Details
- **Language:** C++
- **Key Metrics Calculated:**
    - Completion Time (CT)
    - Turnaround Time (TAT = CT − Arrival Time)
    - Waiting Time (WT = TAT − Burst Time)
    - Average Waiting & Turnaround Times

## ▶️ How to Compile and Run

Navigate to the project directory:
```bash
cd Round-Robin-Scheduler
```

**Compile:**
```bash
g++ round_robin.cpp -o round_robin
```

**Run:**
```bash
./round_robin
```

*Input required:* Number of processes, Arrival times, Burst times, and Time Quantum.

---

# Project 2: System Resource Report Generator (Bonus)

## 🎯 Overview
This project is a **Linux System Administration** tool developed using **Bash Scripting**. It automates the process of monitoring system health by generating comprehensive reports on CPU, Memory, and Disk usage at any given timestamp.

## 🛠 Features
- **Directory Management:** Automatically handles report directory creation.
- **Timestamping:** Generates unique filenames based on the exact execution time.
- **System Metrics:**
    - **CPU:** Core count, Load averages (1m, 5m, 15m), and Top 5 CPU-consuming processes.
    - **Memory:** Total/Free RAM, Swap usage, and Top 5 Memory-consuming processes.
    - **Disk:** Partition usage and available space.

## ▶️ How to Run

Navigate to the project directory:
```bash
cd System-Resource-Monitor
```

**1. Make the script executable (first time only):**
```bash
chmod +x system_report.sh
```

**2. Execute the script:**
```bash
./system_report.sh
```

**Output:**
The script will generate a `.txt` file inside a `./reports` folder containing the system snapshot.

---

## 📎 License
This repository is developed for academic purposes.