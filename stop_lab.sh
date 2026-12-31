#!/bin/bash
$#
container=$1

if docker stop "$container" > /dev/null; then
	echo "Stopped $container at $(date '+%F %T')"
else
	echo "Could not stop $container" >&2
	exit 2
fi
