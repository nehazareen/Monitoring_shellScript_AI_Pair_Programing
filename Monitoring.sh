
#!/bin/bash

# Monitor CPU, RAM, and disk usage.
# Alert when any metric exceeds 1%.

alert() {
    echo "ALERT: $1 usage is above threshold!"
}

for i in {1..5}; do
    cpu_usage=$(top -bn1 | grep "Cpu(s)" | awk '{print $2 + $4}')
    ram_usage=$(free | grep Mem | awk '{print $3/$2 * 100.0}')
    disk_usage=$(df / | awk 'NR==2 {gsub(/%/, "", $5); print $5}')

    if (( $(echo "$cpu_usage > 1" | bc -l) )); then
        alert "CPU"
    fi

    if (( $(echo "$ram_usage > 1" | bc -l) )); then
        alert "RAM"
    fi

    if (( $(echo "$disk_usage > 1" | bc -l) )); then
        alert "Disk"
    fi

    sleep 5
done
