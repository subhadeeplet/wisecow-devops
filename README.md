## DevOps Deployment and Automation

This project demonstrates containerization, Kubernetes deployment, CI/CD automation, and TLS configuration for the Wisecow application.

### Technology Stack
- Bash
- Docker
- Docker Hub
- Kubernetes
- GitHub Actions
- NGINX Ingress Controller
- TLS/HTTPS

### Docker
The application is containerized using a Dockerfile based on Debian Slim.

The container installs the required dependencies:
- Bash
- Fortune
- Cowsay
- Netcat

The Docker image is published to Docker Hub.

### Kubernetes Deployment
The application is deployed to Kubernetes using:
- Deployment with 2 replicas
- NodePort Service
- NGINX Ingress Controller

### CI/CD Pipeline
GitHub Actions automates the following workflow:

1. Checkout source code
2. Build Docker image
3. Push image to Docker Hub
4. Deploy updated image to Kubernetes
5. Verify Kubernetes rollout

A self-hosted GitHub Actions runner connects the GitHub workflow to the local Docker Desktop Kubernetes cluster.

### TLS Configuration
NGINX Ingress Controller is configured to provide HTTPS access to Wisecow.

A self-signed TLS certificate is stored in a Kubernetes TLS Secret.

Local application URL:

https://wisecow.local

Note: The self-signed certificate is suitable for local testing and demonstration. Browsers may display a certificate warning.

### Project Scripts
The project also includes automation scripts for:
- Linux system health monitoring
- Application HTTP health checking

### Environment
The Kubernetes deployment runs locally using Docker Desktop Kubernetes. The cluster must be running for the local application and CD deployment to be available.
