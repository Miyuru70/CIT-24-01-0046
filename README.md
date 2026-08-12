# Docker-Based WordPress Web Application

## Student Information

Registration Number: CIT-24-01-0046

Module: CCS3308 - Virtualization and Containers

## Application Description

This project deploys a Docker-based WordPress web application using two separate services: WordPress and MySQL.

WordPress provides the web interface, while MySQL stores the website database. The two services run in separate Docker containers and communicate through a custom Docker network.

Docker named volumes are used so application and database data remain available when containers are stopped and restarted.

## Deployment Requirements

- Ubuntu Linux or another Linux distribution
- Docker Engine
- Git
- Web browser
- Internet connection

Docker Compose is not required because the application is managed using Bash scripts and Docker commands.

## Application Architecture

The application contains two Docker services:

1. WordPress web application
2. MySQL database

Each service runs in a separate Docker container.

The WordPress container communicates with MySQL through the custom Docker network `wordpress-network`.

## Network Details

Network name:

`wordpress-network`

Network type:

Docker bridge network

WordPress connects to MySQL using:

`mysql-db:3306`

## Volume Details

### mysql-data

Mounted at:

`/var/lib/mysql`

This volume stores the MySQL database persistently.

### wordpress-data

Mounted at:

`/var/www/html`

This volume stores the WordPress application files persistently.

## Container List

### MySQL Container

- Container name: `mysql-db`
- Image: `mysql:8.0`
- Internal port: `3306`
- Host port: `3307`
- Network: `wordpress-network`
- Volume: `mysql-data`
- Restart policy: `unless-stopped`

### WordPress Container

- Container name: `wordpress-app`
- Image: `wordpress:latest`
- Internal port: `80`
- Host port: `8080`
- Network: `wordpress-network`
- Volume: `wordpress-data`
- Restart policy: `unless-stopped`

## Container Configuration

The containers are configured using Docker startup arguments and environment variables.

The MySQL container is configured with the database name, database user, and database password.

The WordPress container is configured with the MySQL hostname, database name, username, and password.

Both containers use the `unless-stopped` restart policy.

## Application Scripts

### prepare-app.sh

Downloads the WordPress and MySQL Docker images and creates the Docker network and persistent volumes.

### start-app.sh

Creates the containers if they do not exist, or starts existing containers if they were previously stopped.

It waits until MySQL is ready before starting WordPress.

### stop-app.sh

Stops the WordPress and MySQL containers without deleting the persistent volumes.

### remove-app.sh

Removes the containers, Docker network, persistent volumes, and Docker images used by the application.

## Preparing the Application

Make the scripts executable:

```bash
chmod +x *.sh
