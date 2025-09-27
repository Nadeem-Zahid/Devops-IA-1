#!/usr/bin/env bash
set -e
for i in {1..10}; do
  status=$(curl -s -o /dev/null -w "%{http_code}" http://localhost:20000 || echo "000")
  echo "Attempt $i: HTTP $status"
  if [ "$status" = "200" ]; then
    echo "Service healthy"
    exit 0
  fi
  sleep 2
done
echo "Service did not respond with 200"
exit 1
