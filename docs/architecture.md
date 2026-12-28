# Infrastructure Architecture

## 1. Overview

This project implements an automated cloud infrastructure on Google Cloud Platform (GCP).

The architecture follows an Infrastructure as Code (IaC) approach using Terraform for infrastructure provisioning and Ansible for server configuration.

GitHub Actions orchestrates the deployment workflows.

The infrastructure is deployed in the `europe-west1` region.

## 2. Architecture Diagram

```mermaid
flowchart TD
    DEV[Developer] --> GH[GitHub Repository]
    GH --> GA[GitHub Actions]

    GA --> TF[Terraform CI/CD]
    GA --> AN[Ansible CI/CD]

    TF -->|OIDC / WIF| IAM[GCP IAM]
    AN -->|OIDC / WIF| IAM

    IAM --> INFRA[GCP Infrastructure]

    INFRA --> VPC[VPC Network]
    VPC --> SUB[Private Subnet]
    SUB --> VM[Debian 12 VM]

    VM --> DOCKER[Docker]
    VM --> NGINX[Nginx]

    AN -->|SSH through IAP| VM

    VM -->|Outbound traffic| NAT[Cloud NAT]
    NAT --> INTERNET[Internet]
```

## 3. GCP Infrastructure

### Compute

| Property | Value |
|---|---|
| Cloud provider | Google Cloud Platform |
| Project | `cloudinfrastructureautomation` |
| Region | `europe-west1` |
| Zone | `europe-west1-b` |
| VM name | `dataops-vm-dev` |
| Operating system | Debian 12 |
| Private IP | `10.10.0.2` |
| Public IP | None |

### Networking

| Component | Resource name |
|---|---|
| VPC | `dataops-vpc-dev` |
| Subnet | `dataops-subnet-dev` |
| Subnet CIDR | `10.10.0.0/24` |
| Cloud Router | `dataops-vpc-dev-router` |
| Cloud NAT | `dataops-vpc-dev-nat` |

The VM operates inside a private subnet and does not have a public IP address.

### Network connectivity

Two main network flows are implemented:

**Inbound administrative access**

- GitHub Actions authenticates to GCP.
- Ansible connects to the VM using SSH.
- Identity-Aware Proxy (IAP) provides the secure tunnel.
- OS Login manages the SSH identity.

**Outbound connectivity**

- The VM sends outbound traffic through Cloud NAT.
- Cloud NAT provides access to external repositories.
- The VM can download system packages without a public IP address.

## 4. Infrastructure Provisioning

Terraform is responsible for provisioning and managing GCP resources.

Its responsibilities include:

- VPC and subnet configuration.
- Cloud networking resources.
- Compute infrastructure.
- IAM and service account configuration.
- Workload Identity Federation configuration.
- Remote Terraform state management using Google Cloud Storage.

Terraform state is stored remotely in a GCS bucket.

## 5. Server Configuration

Ansible manages the configuration of the Debian virtual machine.

The main configuration tasks include:

- Updating system package indexes.
- Installing Docker.
- Installing Nginx.
- Configuring the server through Ansible playbooks.

Ansible connects to the private VM through IAP and uses OS Login for authentication.

## 6. CI/CD Architecture

GitHub Actions provides two independent automation workflows.

### Terraform CI/CD

Responsible for validating Terraform configuration and provisioning infrastructure.

### Ansible CI/CD

Responsible for validating Ansible playbooks and configuring the virtual machine.

The workflows authenticate to GCP using Workload Identity Federation.

## 7. Design Principles

The architecture follows these principles:

- Infrastructure as Code.
- Separation of infrastructure provisioning and configuration management.
- Private-by-default compute infrastructure.
- Centralized identity management.
- Keyless cloud authentication for GitHub Actions.
- Automated and repeatable deployments.
- Separation between validation and deployment.

## 8. Future Improvements

Potential improvements include:

- Centralized monitoring and logging.
- Prometheus and Grafana integration.
- Infrastructure drift detection.
- Least-privilege IAM policies.
- Automated deployment rollback.
- Infrastructure security scanning.