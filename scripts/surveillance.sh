#!/bin/bash
VIP="192.168.56.200"
while true; do
    date '+%H:%M:%S.%3N'
    curl -fsS --max-time 1 "http://$VIP"
    sleep 0.5
done
