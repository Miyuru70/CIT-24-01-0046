#!/bin/bash

echo "Stopping application..."

docker stop wordpress-app 2>/dev/null || true
docker stop mysql-db 2>/dev/null || true

echo "Application stopped."
echo "Persistent data has been preserved."
echo "Run ./start-app.sh to start the application again."
