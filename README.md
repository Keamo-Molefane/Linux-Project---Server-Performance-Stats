# Linux-Project---Server-Performance-Stats
## Description
A Bash-based Linux system monitoring tool that displays CPU usage, memory consumption, disk space, network traffic, and download/upload speeds directly in the terminal.

## Project Overview

The Server Performance Monitoring Tool is a Bash script that collects and displays basic system performance information on a Linux machine.
It provides a quick overview of system resources, helping users monitor important performance statistics directly from the terminal.

## Features

The script displays the following information:
- **System Information:** Hostname, operating system, kernel version, and system uptime.
- **CPU Usage:** Current CPU utilisation percentage.
- **Memory Usage:** Total, used, and available memory, including usage percentage.
- **Disk Usage:** Total, used, and available disk space.
- **Network Usage:** Network interface, total data received, and total data transmitted.
- **Network Speed:** Download and upload speeds measured in Mbps.

## Requirements
- A Linux-based operating system.
- Bash shell.
- Standard Linux utilities:
  - `top`
  - `free`
  - `df`
  - `ip`
  - `awk`
  - `grep`
  - `cut`
  - `uptime`

**Note:** This project was developed and tested using Ubuntu 26.04.1 LTS through Windows Subsystem for Linux (WSL 2).

## How to Run the Project

1. Clone the repository:

   ```bash
   git clone https://github.com/Keamo-Molefane/Linux-Project---Server-Performance-Stats.git
   ```

2. Navigate into the project directory:

   ```bash
   cd server-stats
   ```

3. Give the script execution permission:

   ```bash
   chmod +x server-stats.sh
   ```

4. Run the script:

   ```bash
   ./server-stats.sh
   ```

Alternatively, you can run it using:

```bash
bash server-stats.sh
```

## Project Page

GitHub Repository: https://github.com/Keamo-Molefane/Linux-Project---Server-Performance-Stats.git
Project URL: https://roadmap.sh/projects/server-stats

## Author

Keamogetswe Molefane
