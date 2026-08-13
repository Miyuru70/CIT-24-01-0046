# Docker-Based WordPress Web Application

## Student Information

Registration Number: CIT-24-01-0046

Module: CCS3308 - Virtualization and Containers

## Application Description

This project deploys a Docker-based WordPress web application using two separate services: WordPress and MySQL.

WordPress provides the web interface, while MySQL stores the website database. Each service runs in a separate Docker container. The containers communicate through a custom Docker network.

Docker named volumes are used for persistent storage so that application and database data remain available when the containers are stopped and restarted.

## Deployment Requirements

The following software is required:

- Linux operating system such as Ubuntu
- Docker Engine
- Git
- Web browser
- Internet connection for downloading Docker images

Docker Compose is not required because the application is deployed and managed using Bash scripts and Docker commands.

## Application Architecture

The application consists of two services:

1. WordPress web application
2. MySQL database

Each service runs in a separate Docker container.

The WordPress container communicates with the MySQL container through the custom Docker network named `wordpress-network`.

## Network Details

### Network Name

`wordpress-network`

### Network Type

Docker bridge network

### Purpose

The network allows the WordPress and MySQL containers to communicate using their container names.

WordPress connects to MySQL using:

`mysql-db:3306`

## Volume Details

Two Docker named volumes are used for persistent storage.

### mysql-data

Mounted inside the MySQL container at:

`/var/lib/mysql`

This volume stores the MySQL database persistently.

### wordpress-data

Mounted inside the WordPress container at:

`/var/www/html`

This volume stores the WordPress application files persistently.

These volumes allow the application data to remain available when the containers are stopped and restarted.

## Container List

### MySQL Container

- Container Name: `mysql-db`
- Image: `mysql:8.0`
- Internal Port: `3306`
- Host Port: `3307`
- Network: `wordpress-network`
- Persistent Volume: `mysql-data`
- Restart Policy: `unless-stopped`

### WordPress Container

- Container Name: `wordpress-app`
- Image: `wordpress:latest`
- Internal Port: `80`
- Host Port: `8080`
- Network: `wordpress-network`
- Persistent Volume: `wordpress-data`
- Restart Policy: `unless-stopped`

## Container Configuration

The containers are configured using Docker startup arguments and environment variables.

The MySQL container is configured with:

- Root password
- Database name
- Database user
- Database password

The WordPress container is configured with:

- MySQL database host
- Database name
- Database username
- Database password

Both containers use the `unless-stopped` restart policy.

## Application Scripts

### prepare-app.sh

The `prepare-app.sh` script:

- Downloads the required WordPress and MySQL Docker images.
- Creates the `wordpress-network` Docker network.
- Creates the `mysql-data` named volume.
- Creates the `wordpress-data` named volume.

### start-app.sh

The `start-app.sh` script:

- Checks whether the required Docker network exists.
- Creates the MySQL container if it does not exist.
- Starts the existing MySQL container if it already exists.
- Waits until MySQL is ready.
- Creates the WordPress container if it does not exist.
- Starts the existing WordPress container if it already exists.
- Uses the `unless-stopped` restart policy.
- Displays the URL used to access WordPress.

### stop-app.sh

The `stop-app.sh` script stops the WordPress and MySQL containers without deleting the persistent volumes.

This allows the application to be restarted while preserving the stored data.

### remove-app.sh

The `remove-app.sh` script removes:

- WordPress container
- MySQL container
- Docker network
- Docker named volumes
- WordPress Docker image
- MySQL Docker image

**Warning:** Running this script removes the persistent volumes and permanently deletes the stored application data.

## Preparing the Application

First, make the scripts executable:

```bash
chmod +x *.sh
```

Then prepare the application:

```bash
./prepare-app.sh
```

This downloads the required Docker images and creates the required network and persistent volumes.

## Starting the Application

Run:

```bash
./start-app.sh
```

The script starts the MySQL and WordPress containers.

After the application starts successfully, WordPress can be accessed at:

`http://localhost:8080`

## Accessing the Application

Open a web browser and visit:

`http://localhost:8080`

WordPress is exposed through host port `8080`.

MySQL uses internal port `3306` and is mapped to host port `3307`.

## Stopping the Application

Run:

```bash
./stop-app.sh
```

This stops the WordPress and MySQL containers without deleting their persistent volumes.

The stored application data is preserved.

## Restarting the Application

After stopping the application, run:

```bash
./start-app.sh
```

The existing containers are started again and the application continues using its existing persistent data.

## Removing the Application

Run:

```bash
./remove-app.sh
```

This removes the containers, Docker network, named volumes, and Docker images associated with the application.

**Warning:** Running `remove-app.sh` permanently deletes the data stored in the Docker volumes.

## Example Workflow

### Step 1 - Prepare the Application

```bash
./prepare-app.sh
```

### Step 2 - Start the Application

```bash
./start-app.sh
```

Example output:

```text
Starting Docker application...
Waiting for MySQL to become ready...
MySQL is ready.
Application is running.
WordPress: http://localhost:8080
MySQL host port: 3307
```

### Step 3 - Access WordPress

Open the following address in a web browser:

`http://localhost:8080`

### Step 4 - Stop the Application

```bash
./stop-app.sh
```

Example output:

```text
Stopping application...
Application stopped.
Persistent data has been preserved.
Run ./start-app.sh to start the application again.
```

### Step 5 - Restart the Application

```bash
./start-app.sh
```

The existing application data remains available because it is stored in Docker named volumes.

### Step 6 - Remove the Application

```bash
./remove-app.sh
```

This completely removes the Docker resources created for the application.

## Persistent Storage Test

Persistent storage was tested by creating content in the WordPress application.

The application was then stopped using:

```bash
./stop-app.sh
```

The application was restarted using:

```bash
./start-app.sh
```

The WordPress administrator account and previously created content remained available after the restart.

This confirmed that the `mysql-data` and `wordpress-data` Docker named volumes preserve application state when the containers are stopped and restarted.

## Clean Deployment Test

The application resources were removed using:

```bash
./remove-app.sh
```

The application was then prepared again using:

```bash
./prepare-app.sh
```

and started using:

```bash
./start-app.sh
```

The WordPress initial setup page became available again at:

`http://localhost:8080`

This confirmed that the application can be successfully deployed again from a clean environment.

## Conclusion

This project demonstrates a Docker-based multi-container web application using WordPress and MySQL.

The two services run in separate Docker containers and communicate through a custom Docker network. Docker named volumes provide persistent storage, and the containers use restart policies for automatic recovery.

The four Bash scripts provide a simple method to prepare, start, stop, restart, and completely remove the application.
