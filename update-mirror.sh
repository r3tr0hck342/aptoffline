#!/bin/bash
# Script to update the apt mirror in the running container

CONTAINER_NAME="apt-repo"
HOST_MIRROR_PATH="/home/r3tr0/Documents/MyCreations/aptoffline/apt-mirror"

# Stop the apt-mirror loop in the container
docker exec $CONTAINER_NAME pkill -f "apt-mirror"

# Remove lock file if present
docker exec $CONTAINER_NAME rm -f /var/spool/apt-mirror/var/lock

# Run apt-mirror manually
docker exec $CONTAINER_NAME apt-mirror

# Restart the loop (optional, for auto-updates)
docker exec $CONTAINER_NAME sh -c "while true; do apt-mirror; sleep 86400; done" &

echo "Mirror update initiated. Check logs: docker logs $CONTAINER_NAME"
