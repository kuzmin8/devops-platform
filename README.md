# DevOps Platform

## Project Overview

A personal DevOps portfolio project demonstrating the deployment,
automation, security and operation of a containerized Python web
application on AWS EC2.

The project covers the application delivery lifecycle, from source
code and automated testing to containerization, CI/CD, deployment,
health monitoring and rollback.

## Technology Stack

| Technology | Purpose |
|---|---|
| Python / Flask | Web application |
| Pytest | Automated testing |
| Gunicorn | WSGI application server |
| Linux / Ubuntu | Server operating system |
| Docker | Containerization |
| Docker Compose | Container management |
| Git / GitHub | Version control |
| GitHub Actions | CI/CD automation |
| Docker Hub | Private container registry |
| AWS EC2 | Cloud infrastructure |
| Bash | Deployment and rollback automation |
| Trivy | Vulnerability scanning |
| systemd | Runner service management |

## Architecture

```text
Developer
    |
    v
GitHub Repository
    |
    v
GitHub Actions (CI/CD)
    |
    +-- Test: Pytest
    |
    +-- Build: Docker
    |       |
    |       +-- Trivy vulnerability scan
    |       |
    |       +-- Push image to Docker Hub
    |
    +-- Deploy: Self-hosted runner
            |
            v
          AWS EC2
            |
            +-- Bash deployment script
            +-- Docker Compose
            +-- Gunicorn / Flask
            +-- Health checks
            +-- Rollback logic
```

## Application Endpoints

| Endpoint | Description |
|---|---|
| GET / | Welcome message |
| GET /health | Application health status |
| GET /version | Application version |

## CI/CD Pipeline

The GitHub Actions workflow consists of three jobs:

### Test

- Install Python dependencies.
- Validate dependencies.
- Execute automated tests using Pytest.

### Build

- Build the Docker image.
- Scan the image for vulnerabilities using Trivy.
- Authenticate to the private Docker Hub registry.
- Tag images using the Git commit SHA and latest.
- Push images to Docker Hub on successful main branch pushes.

### Deploy

- Execute the deployment job on an EC2 self-hosted runner.
- Pull the image associated with the Git commit SHA.
- Deploy the application using Docker Compose.
- Wait for the container to become healthy.
- Verify the application through its health endpoint.
- Save the successfully deployed image tag.

## AWS Infrastructure

- Ubuntu EC2 instance.
- VPC and subnet configuration using the default VPC.
- Security Group restricting inbound SSH access.
- Application port bound to localhost.
- Remote application access through SSH port forwarding.
- AWS Budget configured for cost monitoring.
- Self-hosted GitHub Actions runner managed by systemd.

## Container Security

The application uses the following security controls:

- Non-root container user.
- Read-only root filesystem.
- Dropped Linux capabilities.
- No-new-privileges security option.
- Temporary filesystem for writable runtime data.
- CPU, memory and PID limits.
- Private container registry.
- GitHub Actions secrets for registry authentication.
- Automated vulnerability scanning using Trivy.

## Local Development

Create a Python virtual environment:

```bash
python3 -m venv .venv
source .venv/bin/activate
```

Install dependencies:

```bash
python -m pip install -r requirements-dev.txt
```

Run automated tests:

```bash
python -m pytest -v
```

Start the application:

```bash
python -m app.main
```

## Docker

Build the image locally:

```bash
docker build -t devops-platform:local .
```

Run the container:

```bash
docker run --rm -p 127.0.0.1:5000:5000 devops-platform:local
```

Verify application health:

```bash
curl http://127.0.0.1:5000/health
```

## Deployment

The deployment server uses Docker Compose and a Bash script
to manage application versions.

Deploy a specific image:

```bash
./deploy.sh COMMIT_SHA
```

Check container status:

```bash
docker compose ps
```

View application logs:

```bash
docker compose logs --tail=100 app
```

Verify application health:

```bash
curl --fail http://127.0.0.1:5000/health
```

The deployed image tag is stored in a local .env file.

## Rollback Strategy

Docker images are tagged using Git commit SHAs to support
version tracking and rollback.

Manual rollback:

```bash
./deploy.sh PREVIOUS_COMMIT_SHA
```

The automated deployment script:

1. Reads the previously deployed image tag.
2. Attempts to deploy the requested version.
3. Verifies application health.
4. Saves the new tag after successful deployment.
5. Attempts to restore the previous version if deployment fails.
6. Returns a non-zero exit code when deployment fails.

Manual rollback and automatic recovery from an image pull
failure have been successfully tested.

## Repository Structure

```text
devops-platform/
├── .github/
│   └── workflows/
│       └── ci.yml
├── app/
│   ├── __init__.py
│   └── main.py
├── tests/
│   └── test_app.py
├── .dockerignore
├── .gitignore
├── Dockerfile
├── compose.yaml
├── deploy.sh
├── gunicorn.conf.py
├── requirements.txt
├── requirements-dev.txt
└── README.md
```

## Known Limitations

- Trivy scanning is currently report-only and does not block
  deployments containing vulnerabilities.
- Rollback following a failed application health check has
  not been independently tested.
- Concurrent manual deployments are not protected by a
  dedicated locking mechanism.
- The deployment script and Compose configuration on EC2
  require manual synchronization with the repository.
- The self-hosted runner requires a trusted private repository.
- The application runs on a single EC2 instance without
  high availability or zero-downtime deployment.
- Git SHA image tags are used by convention and are not
  enforced as immutable registry references.

## Future Improvements

- Infrastructure as Code using Terraform.
- Configuration management using Ansible.
- Kubernetes and Helm deployment.
- Monitoring with Prometheus and Grafana.
- Centralized logging.
- Automated security gates.
- Improved deployment isolation and availability.

## Project Objectives

This project was developed to gain practical experience in
Linux administration, cloud infrastructure, container security,
CI/CD automation, Bash scripting and application deployment.

## Author

Oleg Kuzmin

Personal DevOps Portfolio Project

