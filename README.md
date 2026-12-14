# Disk Usage Monitor

A small Bash script that checks disk usage on every mounted filesystem and prints an alert level for each.

## Problem

Organisations often face high disk usage. When a disk fills up, services can stop writing logs, data or temporary files and may crash, causing a denial of service (DoS) for users.

## Solution

This script reports how full each filesystem is, so you can act before it runs out of space. It only alerts; it does not delete or free anything.

| Usage | Level |
|---|---|
| 95% and above | CRITICAL ALERT, immediate action required |
| 90% to 94% | Critical |
| 70% to 89% | Warning |
| Below 70% | Normal |

## Usage

```bash
chmod +x disk_usage_monitor.sh
./disk_usage_monitor.sh
```

## Automation with cron

Schedule the script with cron so the check runs without anyone starting it. Open your crontab:

```bash
crontab -e
```

Add this line to run it every 15 minutes and save the output to a log (change the path to where you cloned the repo):

```
*/15 * * * * /bin/bash /path/to/disk-usage-monitor/disk_usage_monitor.sh >> $HOME/disk_usage.log 2>&1
```

## Possible improvements

- Send alerts by email or Slack
- Skip virtual filesystems such as `tmpfs` and `squashfs` (snap mounts always show 100%)
- Rotate the log file so it does not grow without limit
