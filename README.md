# Sakshya Protocol - Infrastructure

This directory contains the infrastructure-as-code and orchestration configurations for the Sakshya Protocol. It supports both local development and cloud-based deployment.

## 🏗️ Components

- **Docker**: Local orchestration for services (`gateway-tee`, `engine-fhe`).
- **Terraform**: Provisioning cloud infrastructure (AWS Nitro Enclaves).

## 🔗 Repositories

- **FHE Engine**: [ProofSakshya/engine-fhe](https://github.com/ProofSakshya/engine-fhe)
- **Gateway TEE**: [ProofSakshya/gateway-tee](https://github.com/ProofSakshya/gateway-tee)

---

## 🐳 Local Development (Docker)

Quickly spin up the Sakshya stack using Docker Compose.

> [!IMPORTANT]
> This setup expects the `engine-fhe` and `gateway-tee` repositories to be cloned in the same parent directory as the `infrastructure` directory.

### Prerequisites
- [Docker](https://docs.docker.com/get-docker/)
- [Docker Compose](https://docs.docker.com/compose/install/)

### Usage
From the `infrastructure/docker` directory:

```bash
# Build and start services
docker-compose up --build

# Run in background
docker-compose up -d
```

**Services:**
- `gateway-tee`: Accessible at `http://localhost:8080`.
- `engine-fhe`: Backend computation engine.

---

## ☁️ Cloud Deployment (Terraform)

Infrastructure for running Sakshya in the cloud with TEE support.

### Prerequisites
- [Terraform](https://developer.hashicorp.com/terraform/downloads)
- AWS CLI configured with appropriate credentials.

### Configuration
The current setup provisions an AWS Nitro Enclaves-ready EC2 instance.

### Usage
From the `infrastructure/terraform` directory:

```bash
# Initialize Terraform
terraform init

# Preview changes
terraform plan

# Apply changes
terraform apply
```

---

## 🛠️ Maintenance

### Docker Clean Up
```bash
docker-compose down --volumes
```

### Terraform Destroy
```bash
terraform destroy
```
