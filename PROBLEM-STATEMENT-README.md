# Problem Statement 2 – Linux Automation Using Bash

## Overview

This assignment demonstrates Linux system administration and automation using Bash scripting.

Two objectives have been implemented:

1. **System Health Monitoring Script** – Monitors CPU, memory, disk utilization, and running processes.
2. **Application Health Checker** – Checks application availability using HTTP status codes and reports whether the application is UP or DOWN.

**Technology Used:** Bash, Linux, Ubuntu, curl, SSH utilities and Kubernetes.

---

# Objective 1: System Health Monitoring Script

## Description

The System Health Monitoring Script monitors important Linux system resources and identifies potential resource utilization issues.

It checks CPU usage, memory usage, disk space, and the number of running processes. If a metric exceeds its predefined threshold, the script generates an alert in the console and records it in a log file.

## Monitoring Parameters

| Parameter | Alert Threshold |
|---|---:|
| CPU Usage | Above 80% |
| Memory Usage | Above 80% |
| Disk Usage | Above 80% |
| Running Processes | Above 300 |

## Features

- Monitors CPU utilization.
- Checks memory consumption.
- Monitors root filesystem disk utilization.
- Counts currently running processes.
- Generates alerts when thresholds are exceeded.
- Records monitoring results with timestamps.
- Maintains a log file for future reference.

## Script Location

```text
scripts/system-monitor.sh
```

## Execution

Give the script execution permission:

```bash
chmod +x scripts/system-monitor.sh
```

Execute the script:

```bash
./scripts/system-monitor.sh
```

## Log File

Monitoring results are stored in:

```text
~/devops-assignment/logs/system-monitor.log
```

View the logs:

```bash
cat ~/devops-assignment/logs/system-monitor.log
```

## Sample Output

```text
==========================================
       SYSTEM HEALTH MONITOR
==========================================

CPU Usage: 15%
Memory Usage: 42%
Root Disk Usage: 35%
Running Processes: 145

2026-12-26 18:30:00 - OK: CPU usage is normal (15%)
2026-12-26 18:30:00 - OK: Memory usage is normal (42%)
2026-12-26 18:30:00 - OK: Disk usage is normal (35%)
2026-12-26 18:30:00 - OK: Running process count is normal (145)

==========================================
```

*Note: The values above are illustrative. Actual values depend on the system.*

---

# Objective 2: Application Health Checker

## Description

The Application Health Checker verifies whether an application is available and responding correctly.

The script uses `curl` to send an HTTP request to a specified application URL and evaluates the returned HTTP status code.

Based on the response, the application is classified as UP or DOWN.

## HTTP Status Evaluation

| HTTP Status Code | Application Status |
|---|---|
| 2xx | UP |
| 3xx | DOWN if the final response remains a redirect |
| 4xx | DOWN |
| 5xx | DOWN |
| 000 | DOWN (connection failure or timeout) |

The script follows redirects using the curl `-L` option, so the final HTTP response determines the result.

## Features

- Checks application availability through HTTP requests.
- Evaluates HTTP response codes.
- Identifies successful and unsuccessful responses.
- Uses connection and request timeouts.
- Displays application status in the console.
- Records results with timestamps.
- Returns an appropriate exit code for automation.

## Script Location

```text
scripts/application-health-checker.sh
```

## Execution

Give execution permission:

```bash
chmod +x scripts/application-health-checker.sh
```

Run the health checker with an application URL:

```bash
./scripts/application-health-checker.sh http://127.0.0.1:4499/
```

The script also accepts other application URLs:

```bash
./scripts/application-health-checker.sh https://example.com
```

For the Wisecow Kubernetes application, the service DNS name is reachable from within the Kubernetes cluster. To test it from the EC2 host, use port forwarding:

```bash
kubectl port-forward svc/wisecow-service 4499:4499 -n wisecow
```

Keep this command running in one terminal. In another terminal, execute:

```bash
./scripts/application-health-checker.sh http://127.0.0.1:4499/
```

## HTTP Status and Exit Codes

| Condition | Exit Code |
|---|---:|
| Application UP | 0 |
| Application DOWN | 1 |

These exit codes allow the script to be integrated into other automation tools and monitoring workflows.

## Log File

Application health results are stored in:

```text
~/devops-assignment/logs/application-health.log
```

View the logs:

```bash
cat ~/devops-assignment/logs/application-health.log
```

## Sample Output

```text
====================================
      APPLICATION HEALTH CHECK
====================================
URL: http://127.0.0.1:4499/
HTTP Status: 200
Application Status: UP
Message: Application is functioning correctly
Time: 2026-12-26 18:30:00
====================================
```

*Note: This is illustrative output. Actual values depend on the application response.*

---

# Repository Structure

```text
wisecow-kubernetes-deployment/
│
├── scripts/
│   ├── system-monitor.sh
│   └── application-health-checker.sh
│
├── k8s/
│   ├── deployment.yaml
│   ├── service.yaml
│   ├── namespace.yaml
│   ├── ingressroute.yaml
│   └── github-actions-rbac.yaml
│
├── Dockerfile
├── README.md
├── PROBLEM-STATEMENT-README.md
└── wisecow.sh
```

# Skills Demonstrated

- Linux system administration.
- Bash scripting and automation.
- CPU, memory and disk monitoring.
- Linux process management.
- HTTP status code handling.
- Application availability monitoring.
- Logging and alert generation.
- Command-line utilities such as `curl`, `df`, `free`, `ps`, and `top`.
- Kubernetes application health verification.

# Conclusion

Both objectives demonstrate practical Bash scripting for Linux administration and application monitoring.

The System Health Monitoring Script helps identify resource utilization problems, while the Application Health Checker verifies application availability using HTTP response codes.

These scripts provide a foundation for automating routine DevOps monitoring tasks.
