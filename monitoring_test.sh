#!/bin/bash

PROCESS="test"
URL="https://test.com/monitoring/test/api"
LOG="/var/log/monitoring.log"
PID="/var/run/monitoring.pid"

log_message() {
    local message="$1"
    echo "$(date '+%d-%m-%Y %H:%M:%S') - $message" >> "$LOG"
}

check_test_process() {
    pgrep -x "$PROCESS"
}

ping_to_url() {
    curl -s -o /dev/null -w "%{http_code}" \
        --connect-timeout 5 \
        --max-time 10 \
        "$URL"
}
main() {
    current_pid=$(check_test_process)

    if [ -z "$current_pid" ]; then
        exit 0
    fi

    if [ -f "$PID" ]; then
        previous_pid=$(cat "$PID")
        if [ "$current_pid" != "$previous_pid" ]; then
            log_message "Process $PROCESS restarted. Now pid: $current_pid, Old pid: $previous_pid"
        fi
    fi
    echo "$current_pid" > "$PID"
    response=$(ping_to_url)
    if [ "$response" = "200" ]; then
        log_message "$PROCESS is working (pid: $current_pid)"
    else
        log_message "$URL unavailable. HTTP code: $response"
    fi
}
