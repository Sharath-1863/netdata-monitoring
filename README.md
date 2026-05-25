# Netdata Monitoring Dashboard Project

## Project Objective

The goal of this project is to learn the basics of system monitoring using Netdata. This project demonstrates how to monitor system health, create alerts, and automate installation and testing using shell scripts.

---

## Project Reference

https://roadmap.sh/projects/simple-monitoring-dashboard

---

## Technologies Used

- Ubuntu Linux
- Netdata
- Shell Scripting
- Stress utility

---

## Features Implemented

- Installed Netdata on Ubuntu
- Monitored system metrics:
  - CPU utilization
  - Memory usage
  - Disk I/O
- Accessed monitoring dashboard via browser
- Configured CPU usage alert
- Generated test workload using stress tool
- Automated setup and testing using shell scripts

---

## Dashboard Access

Open browser:

http://localhost:19999

---

## Alert Configuration

Configured a CPU usage alert:

- Alert Name: high_cpu
- Trigger Condition: CPU usage > 50%
- Frequency: Every 5 seconds

Configuration:

```yaml
alarm: high_cpu
on: system.cpu

lookup: average -10s percentage of user

every: 5s

warn: $this > 50

info: CPU usage above 50%
```

---

## Scripts

### setup.sh

Installs:

- Netdata
- Required packages
- Enables health monitoring

Run:

```bash
./setup.sh
```

---

### test_dashboard.sh

Generates CPU load:

```bash
./test_dashboard.sh
```

This helps test:

- Dashboard metrics
- Alert triggering

---

### cleanup.sh

Removes Netdata:

```bash
./cleanup.sh
```

---

## Testing Steps

1. Install Netdata

```bash
./setup.sh
```

2. Open dashboard:

```text
http://localhost:19999
```

3. Run test:

```bash
./test_dashboard.sh
```

4. Observe:

- CPU spike
- Alert notification
- Dashboard metrics

---

## Project Structure

```text
netdata-monitoring/
├── setup.sh
├── test_dashboard.sh
├── cleanup.sh
├── README.md
```

---

