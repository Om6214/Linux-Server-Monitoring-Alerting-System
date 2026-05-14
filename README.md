#  Linux Server Monitoring & Alerting System

A hands-on Linux project featuring real-time server monitoring with **Prometheus + Node Exporter + Grafana**, custom shell-based alerting for SSH brute-force attacks and disk usage, deployed on **Rocky Linux 10**.

---

##  Screenshots

| | |
|---|---|
|![screenshots/grafana-overview.png](<screenshots/Screenshot From 2026-05-14 21-23-41.png>)) | ![alt text](<screenshots/Screenshot From 2026-05-14 21-24-05.png>) |
![alt text](<screenshots/Screenshot From 2026-05-14 21-55-08.png>) |  ![Disk Monitor Alert Log (99% critical)](<screenshots/Screenshot From 2026-05-14 21-57-39.png>) |
| ![alt text](<screenshots/Screenshot From 2026-05-14 21-45-56.png>) | ![alt text](<screenshots/Screenshot From 2026-05-14 21-51-00.png>) | 
| ![!\[Disk Alert Log\](screenshots/disk-alert-log.png) ](<screenshots/Screenshot From 2026-05-14 22-16-58.png>)| ![alt text](<screenshots/Screenshot From 2026-05-14 21-57-05.png>) |


---

##  Architecture

![alt text](architecture/linuxarchi.png)

---

##  Stack

| Component | Role |
|---|---|
| Rocky Linux 10.1 | OS for both VMs (KVM/libvirt) |
| Prometheus | Metrics collection & storage |
| Node Exporter | System metrics agent on serverb |
| Grafana | Visualization dashboards |
| Bash + Cron | Custom SSH & disk alerting |

---

##  Project Structure

```
linux-monitoring-project/
├── README.md
├── prometheus/
│   └── prometheus.yml            # Prometheus scrape config
├── scripts/
│   ├── ssh_alert.sh              # SSH brute-force detector (cron)
│   └── disk_monitor.sh
│   └── Disk usage monitor (cron)
|   └── clean_up.sh (cron)
├── grafana/
│   └── node-exporter-full.json   
└── screenshots/
    ├── grafana-overview.png
    ├── grafana-disk-spike.png
    ├── grafana-disk-iops.png
    ├── prometheus-target.png
    ├── ssh-alert-log.png
    └── disk-alert-log.png
```

---

##  Setup Guide

### Prerequisites

- Two Rocky Linux 10 VMs (KVM/libvirt or VirtualBox)
  - `servera` – monitoring server
  - `serverb` – target/monitored server
- Both VMs on the same host-only / NAT network

---

### 1. Installed & Configured Node Exporter on `serverb`


### 2. Installed & enabled Prometheus on `servera` 

### 3. Configure Prometheus (`prometheus/prometheus.yml`)

```yaml
global:
  scrape_interval: 15s

scrape_configs:
  - job_name: 'serverb'
    static_configs:
      - targets: ['192.168.122.28:9100']
        labels:
          instance: '192.168.122.28:9100'
```




### 4. Install Grafana on `servera`


### 5. SSH Brute-Force Alert Script (`scripts/ssh_alert.sh`)

This script runs every 10 minutes via cron and logs failed SSH login attempts.



### 6. Disk Usage Monitor Script (`scripts/disk_monitor.sh`)

Alerts when any mounted filesystem exceeds 90% usage.


---

##  Key Metrics Observed

| Metric | Observed Value | Notes |
|---|---|---|
| CPU Busy (peak) | 84.0% | During dd disk-fill stress test |
| RAM Used | ~23% | Stable across tests |
| Root FS Used | 98.7% | After 20 GiB pressurefile write |
| Disk Write Speed (peak) | ~500 kB/s | Node Exporter – Disk Read/Write Data |
| Disk Write IOps (peak) | ~15 io/s | Node Exporter – Disk IOps |
| SWAP Used | 0.0% | Not needed; sufficient RAM |
| SSH Failed Attempts | 5 in 10 mins | Triggered alert log correctly |

---



##  What I Learned

- Installing and configuring Prometheus and Node Exporter from scratch
- Setting up Grafana with a production-grade dashboard (Node Exporter Full, ID: 1860)
- Writing shell scripts for automated monitoring and alerting using cron
- Simulating real-world failure scenarios (disk pressure, SSH brute force)
- Reading and understanding system metrics: CPU iowait, disk IOps, queue size, network throughput
- Understanding how `/var/log/` and `journalctl` work for Linux log management

---

## 🔗 References

- [Prometheus Docs](https://prometheus.io/docs/)
- [Node Exporter GitHub](https://github.com/prometheus/node_exporter)
- [Grafana Node Exporter Full Dashboard (ID: 1860)](https://grafana.com/grafana/dashboards/1860)
- [Rocky Linux](https://rockylinux.org/)