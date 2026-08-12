#!/bin/bash

echo "Removing Docker application..."

# Remove containers
docker rm -f wordpress-app 2>/dev/null || true
docker rm -f mysql-db 2>/dev/null || true

# Remove network
docker network rm wordpress-network 2>/dev/null || true

# Remove persistent volumes
docker volume rm mysql-data 2>/dev/null || true
docker volume rm wordpress-data 2>/dev/null || true

# Remove images used by the application
docker image rm wordpress:latest 2>/dev/null || true
docker image rm mysql:8.0 2>/dev/null || true

echo "Application resources removed."
