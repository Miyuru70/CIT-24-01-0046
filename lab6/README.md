# CCS3308 - Virtualization and Containers

## Lab 06 - Kubernetes Fundamentals with Minikube

This lab demonstrates Kubernetes fundamentals using a local Minikube cluster. It covers Pods, Deployments, Services, scaling, self-healing, rolling updates, rollbacks, a multi-tier application, persistent storage, and troubleshooting.

## Application Architecture

| Tier     | Resource         | Docker Image         | Port |
| -------- | ---------------- | -------------------- | ---- |
| Frontend | Deployment       | nginx:alpine         | 80   |
| API      | Deployment       | kennethreitz/httpbin | 80   |
| Cache    | Deployment       | redis:7-alpine       | 6379 |
| Database | StatefulSet      | postgres:16-alpine   | 5432 |

## Kubernetes Resources

The frontend is exposed using a NodePort Service. The API and cache use ClusterIP Services. PostgreSQL uses a StatefulSet with a headless Service and a 1Gi PersistentVolumeClaim.

## Running the Application

Start the Minikube cluster:

```bash
minikube start --driver=docker
```

Apply the Kubernetes manifests:

```bash
kubectl apply -f k8s/
```

Check the resources:

```bash
kubectl get all
```

## Self-Healing

The frontend Deployment was configured with three replicas. A Deployment-managed Pod was manually deleted, and Kubernetes automatically created a replacement Pod to restore the desired replica count.

## Scaling

The frontend Deployment was scaled from three replicas to five replicas and then scaled down to two replicas.

## Service Access

The frontend was exposed through a NodePort Service and accessed using:

```bash
minikube service frontend --url
```

## Rolling Update and Rollback

The frontend Deployment was updated to `nginx:1.27-alpine`. The rollout status was verified and the Deployment was then rolled back successfully.

## Multi-Tier Application

The full application consists of four tiers:

* Frontend - nginx
* API - httpbin
* Cache - Redis
* Database - PostgreSQL

Internal connectivity was verified from a temporary BusyBox Pod by accessing `api-service` and resolving `cache-service`.

## Database Persistence

PostgreSQL was deployed as a StatefulSet with persistent storage. A test row was inserted into the database before deleting `postgres-0`. After Kubernetes recreated the Pod, the test row was still available, demonstrating persistent data storage.

## Troubleshooting

A deliberately invalid nginx image tag was used to create a broken Pod. The Pod entered the `ImagePullBackOff` state. The problem was investigated using `kubectl get pods` and `kubectl describe pod broken-pod`.

## Evidence

Screenshots for the numbered lab tasks are stored in the `screenshots/` directory. Answers to Checkpoint Questions Q1-Q9 are provided in `answers.md`.
