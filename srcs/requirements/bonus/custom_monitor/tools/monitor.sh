#!/bin/sh
while true; do
  docker ps --format '{{.Names}}: {{.Status}}' >/tmp/container-status.txt 2>/dev/null || true
  sleep 30
done
