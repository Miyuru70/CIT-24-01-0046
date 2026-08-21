# Lab 06 - Checkpoint Answers

## Checkpoint Q1

The control plane manages the Kubernetes cluster and makes decisions about how workloads should run. It contains components such as the API Server, Scheduler, Controller Manager, and etcd. A worker node runs the application workloads and uses components such as kubelet, kube-proxy, and the container runtime.

### Cluster Component Mapping

| Observed Pod                     | Component          | Type          |
| -------------------------------- | ------------------ | ------------- |
| kube-apiserver-minikube          | API Server         | Control Plane |
| etcd-minikube                    | etcd               | Control Plane |
| kube-scheduler-minikube          | Scheduler          | Control Plane |
| kube-controller-manager-minikube | Controller Manager | Control Plane |
| kube-proxy-bddvw                 | kube-proxy         | Worker Node   |

The kubelet did not appear as a Pod because it runs directly as a service on the node rather than as a normal Kubernetes Pod.

## Checkpoint Q2

Before deletion, the frontend Pod had the IP address `10.244.0.4`. After I deleted the Pod and recreated it using the same manifest, the new Pod received the IP address `10.244.0.5`.

This demonstrates that Pods are ephemeral. A recreated Pod is a new instance and is not guaranteed to retain the IP address of the previous Pod.

## Checkpoint Q3

The frontend Deployment had a desired state of three replicas. When one of its Pods was manually deleted, the actual state dropped below the desired state. The Kubernetes controller continuously monitored the Deployment, detected the difference between the desired and actual states, and created a replacement Pod. This reconciled the actual state with the desired state and restored the required three replicas.

## Checkpoint Q4

The frontend and database are separate Kubernetes workloads with their own configurations. Kubernetes allows each service to scale independently. Therefore, the frontend Deployment can be increased or decreased without changing the PostgreSQL StatefulSet or its replica count.

## Checkpoint Q5

Port-forward creates a temporary connection from a local machine port directly to a Pod. A Service provides a stable network endpoint for accessing Pods selected by labels.

Services are important because Pods are ephemeral and their IP addresses can change when they are replaced. Applications can communicate through the stable Service instead of depending on individual Pod IP addresses.

## Checkpoint Q6

Kubernetes Deployments provide built-in rolling update and rollback functionality. During an update, Kubernetes can gradually replace existing Pods while maintaining the required application state. If necessary, the Deployment can also be returned to its previous revision using a rollback.

Docker Compose alone does not provide the same Kubernetes orchestration and built-in controlled rolling update and rollback behaviour across replicas, making this type of update more difficult to perform safely.

## Checkpoint Q7

The frontend and API tiers use Deployments because they are stateless. Their Pods can be replaced or scaled without requiring stable identities or persistent storage.

PostgreSQL is stateful and therefore uses a StatefulSet. The StatefulSet provides stable Pod naming such as `postgres-0`, ordered management, and persistent storage through a PersistentVolumeClaim.

## Checkpoint Q8

The data would not reliably survive if PostgreSQL were deployed without a PersistentVolumeClaim because data stored only inside the container filesystem is tied to that container's lifecycle.

The PersistentVolumeClaim keeps the PostgreSQL data separate from the Pod lifecycle. This allowed the recreated `postgres-0` Pod to access the existing data and the `lab6 test row` remained available after the original Pod was deleted.

## Checkpoint Q9

The broken Pod showed the status `ImagePullBackOff`. This is related to the Pod statuses discussed in the lecture but is not exactly one of Running, Pending, CrashLoopBackOff, or OOMKilled.

`ImagePullBackOff` means Kubernetes could not pull the requested container image. In this lab, the image used the deliberately invalid tag `nginx:definitely-not-a-real-tag`, so Kubernetes could not find and download the image and continued retrying with increasing delays.

