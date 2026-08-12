#!/bin/bash

echo "Preparing Docker application..."

# Download required Docker images
docker pull mysql:8.0
docker pull wordpress:latest

# Create Docker network if it does not already exist
if ! docker network inspect wordpress-network >/dev/null 2>&1; then
    docker network create wordpress-network
    echo "Network created: wordpress-network"
else
    echo "Network already exists: wordpress-network"
fi

# Create MySQL persistent volume if it does not already exist
if ! docker volume inspect mysql-data >/dev/null 2>&1; then
    docker volume create mysql-data
    echo "Volume created: mysql-data"
else
    echo "Volume already exists: mysql-data"
fi

# Create WordPress persistent volume if it does not already exist
if ! docker volume inspect wordpress-data >/dev/null 2>&1; then
    docker volume create wordpress-data
    echo "Volume created: wordpress-data"
else
    echo "Volume already exists: wordpress-data"
fi

echo "Application preparation completed."
