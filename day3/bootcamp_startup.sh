#!/bin/bash
while true
do
    echo "Hello! My Linux service is running: $(date)" >> /tmp/bootcamp_startup.log
    sleep 5
done
