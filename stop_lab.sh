#!/bin/bash
container="mysql84"

if docker stop "$container" > /dev/null; then
  echo "Stopped $container at $(date '+%F %T')"
else
  echo "Could not stop $container" >&2
  exit 2
fi
