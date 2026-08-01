# Lab 6 – Kubernetes Fundamentals with Minikube

## Overview
This lab deploys a 4-tier application (nginx frontend, httpbin API, Redis cache,
Postgres database) on a local Minikube cluster to demonstrate Kubernetes
Deployments, Services, StatefulSets, self-healing, scaling, and rolling updates.

## Prerequisites
- Docker
- kubectl
- Minikube

## How to run
\`\`\`bash
minikube start --driver=docker
kubectl apply -f k8s/
kubectl get all
minikube service frontend --url
\`\`\`

## Architecture
Frontend (nginx, NodePort) → API (httpbin, ClusterIP) → Cache (redis, ClusterIP)
                                                        → Database (postgres, headless Service + StatefulSet + PVC)

## Cleanup
\`\`\`bash
kubectl delete -f k8s/
minikube stop
\`\`\`

## Author
Manilka Theekshana — CIT-24-01-0059
