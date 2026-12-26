# Cow wisdom web server

## Prerequisites

```
sudo apt install fortune-mod cowsay -y
```

## How to use?

1. Run `./wisecow.sh`
2. Point the browser to server port (default 4499)

## What to expect?
![wisecow](https://github.com/nyrahul/wisecow/assets/9133227/8d6bfde3-4a5a-480e-8d55-3fef60300d98)

# Problem Statement
Deploy the wisecow application as a k8s app

## Requirement
1. Create Dockerfile for the image and corresponding k8s manifest to deploy in k8s env. The wisecow service should be exposed as k8s service.
2. Github action for creating new image when changes are made to this repo
3. [Challenge goal]: Enable secure TLS communication for the wisecow app.

## Expected Artifacts
1. Github repo containing the app with corresponding dockerfile, k8s manifest, any other artifacts needed.
2. Github repo with corresponding github action.
3. Github repo should be kept private and the access should be enabled for following github IDs: nyrahul

##MY WORK

# Wisecow Application – Kubernetes Deployment with CI/CD

A containerized Wisecow application deployed on an AWS EC2-based Kubernetes cluster, with automated Docker image building, publishing, and Kubernetes deployment using GitHub Actions.

## Project Overview

This project demonstrates an end-to-end DevOps workflow using Docker, Kubernetes, Helm, Traefik, and GitHub Actions.

The application is containerized using Docker and deployed on Kubernetes with two replicas. GitHub Actions automates image building and publishing to Docker Hub, followed by deployment to the Kubernetes cluster through a self-hosted runner.

## Architecture

```text
Developer
    |
    | Git Push (main)
    v
GitHub Repository
    |
    v
GitHub Actions CI
    |
    | Build Docker Image
    | Push to Docker Hub
    v
Docker Hub
    |
    v
GitHub Actions CD
(Self-hosted Runner on AWS EC2)
    |
    | kubectl set image
    v
Kubernetes Cluster
    |
    +---- Wisecow Deployment (2 Replicas)
    |
    +---- Wisecow Service (NodePort)
    |
    +---- Traefik Ingress Controller
                |
                v
          HTTPS Access
```

## Technology Stack

| Technology | Purpose |
|---|---|
| AWS EC2 | Kubernetes infrastructure |
| Ubuntu | Operating system |
| Docker | Application containerization |
| Docker Hub | Container image registry |
| Kubernetes | Container orchestration |
| Helm | Kubernetes package management |
| Calico | Kubernetes networking |
| Traefik | Ingress controller and HTTPS routing |
| GitHub Actions | CI/CD automation |
| Linux | Server administration |
| Bash | Shell scripting |

## Application Containerization

The application is packaged using a custom Dockerfile based on Ubuntu 24.04.

Dependencies include:
- Bash
- Fortune
- Cowsay
- Netcat

Build the Docker image:

```bash
docker build -t atique55md/wisecow:latest .
```

Run the container locally:

```bash
docker run -d -p 4499:4499 --name wisecow atique55md/wisecow:latest
```

## Docker Hub

Docker images are published to:

**Docker Hub:** https://hub.docker.com/r/atique55md/wisecow

The CI pipeline publishes:
- `latest`
- Git commit SHA tag

## Kubernetes Deployment

The application is deployed in the `wisecow` namespace with two replicas.

Kubernetes resources:
- Namespace
- Deployment
- Service
- IngressRoute
- TLS Secret
- GitHub Actions ServiceAccount
- RBAC Role and RoleBinding

Check deployment:

```bash
kubectl get deployments -n wisecow
kubectl get pods -n wisecow -o wide
kubectl get services -n wisecow
```

Check application rollout:

```bash
kubectl rollout status deployment/wisecow-deployment -n wisecow
```

## Ingress and HTTPS

Traefik is used as the Kubernetes Ingress Controller.

The application is exposed through an HTTPS IngressRoute using a self-signed TLS certificate.

**Note:** A self-signed certificate is used because this project does not use a registered domain name. Browsers may display a certificate warning.

## CI/CD Pipeline

GitHub Actions automates the build, push, and deployment process.

### Continuous Integration (CI)

Triggered when code is pushed to the `main` branch.

1. Checkout source code.
2. Set up Docker Buildx.
3. Authenticate with Docker Hub using GitHub Secrets.
4. Build the Docker image.
5. Push the image to Docker Hub with `latest` and commit SHA tags.

### Continuous Deployment (CD)

Runs after the CI job succeeds.

1. Execute on a self-hosted GitHub Actions runner hosted on the Kubernetes control-plane EC2 instance.
2. Authenticate with Kubernetes using a dedicated ServiceAccount.
3. Update the deployment image using the Git commit SHA.
4. Wait for the Kubernetes rollout.
5. Verify the running pods.

### GitHub Secrets

Configure these repository secrets:

| Secret | Purpose |
|---|---|
| `DOCKERHUB_USERNAME` | Docker Hub username |
| `DOCKERHUB_TOKEN` | Docker Hub access token |

Never commit credentials, Kubernetes tokens, or TLS private keys to the repository.

## Repository Structure

```text
wisecow-kubernetes-deployment/
│
├── .github/
│   └── workflows/
│       └── ci-cd.yml
│
├── k8s/
│   ├── namespace.yaml
│   ├── deployment.yaml
│   ├── service.yaml
│   ├── ingressroute.yaml
│   └── github-actions-rbac.yaml
│
├── .gitignore
├── Dockerfile
├── LICENSE
├── README.md
└── wisecow.sh
```

## Key DevOps Concepts Demonstrated

- Docker image creation and publishing.
- Kubernetes deployments and replica management.
- Kubernetes Services and NodePort.
- Ingress routing and TLS configuration.
- Helm-based installation.
- Kubernetes RBAC and ServiceAccounts.
- GitHub Actions workflow automation.
- Self-hosted runner configuration.
- Automated rolling updates and rollout verification.

## Future Improvements

- Integrate Prometheus and Grafana monitoring.
- Implement centralized logging.
- Use a managed container registry.
- Configure a registered domain with a trusted TLS certificate.
- Introduce infrastructure provisioning using Terraform.

## Author

**Md Atique**

GitHub: https://github.com/atique5md

Project Repository: https://github.com/atique5md/wisecow-kubernetes-deployment

