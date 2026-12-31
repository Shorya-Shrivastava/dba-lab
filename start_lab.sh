#!/bin/bash
if [ $# -ne 1 ]; then
  echo "Usage: $0 <container>" >&2
  exit 3
fi
container=$1
script_dir="$(cd "$(dirname "$0")" && pwd)"
log_file="$script_dir/lab.log"
now="$(TZ=Asia/Kolkata date '+%F %T %Z')"

if docker start "$container" > /dev/null; then
	echo "Started $container server at $now" | tee -a "$log_file"
	if docker exec "$container" mysql -uroot -p > /dev/null; then
		echo "Mysql Logged in on $container at $now" | tee -a "$log_file"
	else
		echo "Mysql Login failed on $container at $now" | tee -a "$log_file"
		exit 2
	fi
else
	echo "Could not start $container server at $now" | tee -a "$log_file" >&2
	exit 2
fi
