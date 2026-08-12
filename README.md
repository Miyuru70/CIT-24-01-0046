# Docker-Based WordPress Web Application

## Student Information

Registration Number: CIT-24-01-0046

## Application Description

This project deploys a Docker-based WordPress web application using two separate services: WordPress and MySQL.

WordPress provides the web interface while MySQL stores the website's database information. The containers communicate through a custom Docker network.

Persistent Docker volumes are used so application and database information can remain available after the containers are stopped or recreated.

## Deployment Requirements

The following software is required:

- Ubuntu Linux or another Linux distribution
- Docker Engine
- Git
- Web browser
- Internet connection for downloading Docker images

Docker Compose is not required because the application is managed using Bash scripts and Docker commands.

## Application Architecture

The application contains two Docker containers:

1. WordPress container
2. MySQL database container

The WordPress container communicates with the MySQL container through the `wordpress-network` Docker network.

## Network Details

Network name:

`wordpress-network`

Network type:

Docker bridge network

Purpose:

Allows the WordPress container and MySQL container to communicate securely using container names.

## Volume Details

Two Docker named volumes are used.

### mysql-data

Mounted to:

`/var/lib/mysql`

Purpose:

Stores MySQL database information persistently.

### wordpress-data

Mounted to:

`/var/www/html`

Purpose:

Stores WordPress application files persistently.

The volumes allow application data to remain available when containers are stopped or recreated.

## Container Configuration

### MySQL Container

Container name:

`mysql-db`

Image:

`mysql:8.0`

Internal port:

`3306`

Host port:

`3307`

Database name:

`wordpress`

Docker network:

`wordpress-network`

Persistent volume:

`mysql-data`

Restart policy:

`unless-stopped`

### WordPress Container

Container name:

`wordpress-app`

Image:

`wordpress:latest`

Internal port:

`80`

Host port:

`8080`

Docker network:

`wordpress-network`

Persistent volume:

`wordpress-data`

Restart policy:

`unless-stopped`

WordPress connects to the MySQL container using:

`mysql-db:3306`

## Files

### prepare-app.sh

Downloads the required Docker images and creates the Docker network and persistent volumes.

### start-app.sh

Creates and starts the MySQL and WordPress containers.

The script configures the containers, connects them to the Docker network, enables automatic restart behavior, and displays the URL used to access the application.

### stop-app.sh

Stops the WordPress and MySQL containers without deleting persistent data.

### remove-app.sh

Deletes the containers, Docker network, persistent volumes, and Docker images used by the application.

## Preparing the Application

Make the scripts executable:

```bash
chmod +x *.sh

add:

````markdown
## Preparing the Application

Run:

```bash
./prepare-app.sh
