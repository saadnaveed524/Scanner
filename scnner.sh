#!/bin/bash

# Check if enough arguments were provided
if [ "$#" -lt 2 ]; then
    echo "Usage: $0 <target_ip> <starting_port> [<ending_port>]"
    exit 1
fi

TARGET="$1"
START_PORT="${2:-1}"
END_PORT="${3:-65535}"

echo "Scanning $TARGET from port $START_PORT to $END_PORT..."

for PORT in $(seq $START_PORT $END_PORT); do
    timeout 0.1 bash -c "</dev/tcp/$TARGET/$PORT" && \
        echo "[+] Port $PORT is OPEN"
done