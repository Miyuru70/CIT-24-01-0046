#!/bin/bash

echo "Starting Docker application..."

# Check required network
if ! docker network inspect wordpress-network >/dev/null 2>&1; then
    echo "Error: wordpress-network does not exist."
    echo "Run ./prepare-app.sh first."
    exit 1
fi

# Start or create MySQL container
if docker container inspect mysql-db >/dev/null 2>&1; then
    echo "Starting existing MySQL container..."
    docker start mysql-db >/dev/null
else
    echo "Creating MySQL container..."

    docker run -d \
      --name mysql-db \
      --network wordpress-network \
      --restart unless-stopped \
      -p 3307:3306 \
      -e MYSQL_ROOT_PASSWORD=rootpassword \
      -e MYSQL_DATABASE=wordpress \
      -e MYSQL_USER=wordpressuser \
      -e MYSQL_PASSWORD=wordpresspass \
      -v mysql-data:/var/lib/mysql \
      mysql:8.0
fi

echo "Waiting for MySQL to become ready..."

MYSQL_READY=false

for i in {1..30}; do
    if docker exec mysql-db mysqladmin ping -h localhost -uroot -prootpassword --silent >/dev/null 2>&1; then
        echo "MySQL is ready."
        MYSQL_READY=true
        break
    fi
    sleep 2
done

if [ "$MYSQL_READY" = false ]; then
    echo "Error: MySQL did not become ready."
    exit 1
fi

# Start or create WordPress container
if docker container inspect wordpress-app >/dev/null 2>&1; then
    echo "Starting existing WordPress container..."
    docker start wordpress-app >/dev/null
else
    echo "Creating WordPress container..."

    docker run -d \
      --name wordpress-app \
      --network wordpress-network \
      --restart unless-stopped \
      -p 8080:80 \
      -e WORDPRESS_DB_HOST=mysql-db:3306 \
      -e WORDPRESS_DB_USER=wordpressuser \
      -e WORDPRESS_DB_PASSWORD=wordpresspass \
      -e WORDPRESS_DB_NAME=wordpress \
      -v wordpress-data:/var/www/html \
      wordpress:latest
fi

echo ""
echo "Application is running."
echo "WordPress: http://localhost:8080"
echo "MySQL host port: 3307"
echo ""
echo "Open http://localhost:8080 in your web browser."
