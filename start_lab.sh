#!/bin/bash
container="mysql84"

if docker start "$container" > /dev/null; then
  echo "Started $container at $(date '+%F %T')"
else
  echo "Could not start $container" >&2
  exit 2
fi
