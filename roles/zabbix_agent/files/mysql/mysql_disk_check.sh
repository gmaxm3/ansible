#!/bin/bash

DEFAULT_WARN_GB=150
DEFAULT_CRIT_GB=100
warn_gb=${1:-$DEFAULT_WARN_GB}
crit_gb=${2:-$DEFAULT_CRIT_GB}
min_warn=$((warn_gb * 1024 * 1024 * 1024))
min_crit=$((crit_gb * 1024 * 1024 * 1024))
free=$(df -B1 / | awk 'NR==2 {print $4}')
mysql_size=$(du -sb /var/lib/mysql 2>/dev/null | awk '{print $1}')
threshold_warn=$((mysql_size * 3 / 10))     # 30%
threshold_crit=$((mysql_size * 25 / 100))   # 25%
if [ "$threshold_warn" -gt "$min_warn" ]; then
    final_warn=$threshold_warn
else
    final_warn=$min_warn
fi

if [ "$threshold_crit" -gt "$min_crit" ]; then
    final_crit=$threshold_crit
else
    final_crit=$min_crit
fi

if [ "$free" -lt "$final_crit" ]; then
    echo 2  # критически мало места
elif [ "$free" -lt "$final_warn" ]; then
    echo 1  # мало места
else
    echo 0  # достаточно места
fi
