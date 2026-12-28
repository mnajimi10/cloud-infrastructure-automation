# Cloud Infrastructure Automation

**Infrastructure as Code · Configuration Management · CI/CD · Google Cloud Platform**

Automated cloud infrastructure provisioning and server configuration on Google Cloud Platform using Terraform, Ansible, and GitHub Actions.

The project demonstrates an end-to-end Infrastructure as Code approach, from provisioning cloud resources to configuring a private Linux virtual machine through automated CI/CD pipelines.

## Architecture

```mermaid
flowchart TD
    A[Developer] -->|Git Push| B[GitHub Repository]
    B --> C[GitHub Actions]

    C --> D[Terraform CI/CD]
    C --> E[Ansible CI/CD]

    D -->|OIDC / WIF| F[GCP IAM]
    E -->|OIDC / WIF| F

    F --> G[Terraform Service Account]

    G --> H[GCP Infrastructure]
    H --> I[VPC]
    H --> J[Subnet]
    H --> K[Cloud Router + NAT]
    H --> L[Debian 12 VM]

    E -->|SSH through IAP| L
    L --> M[Docker]
    L --> N[Nginx]
```

### Infrastructure overview

| Component | Configuration |
|---|---|
| Cloud provider | Google Cloud Platform |
| Region | `europe-west1` |
| Availability zone | `europe-west1-b` |
| Virtual machine | `dataops-vm-dev` |
| Operating system | Debian 12 |
| VPC | `dataops-vpc-dev` |
| Subnet | `dataops-subnet-dev` |
| Private IP | `10.10.0.2` |
| Network access | Identity-Aware Proxy (IAP) |
| Outbound connectivity | Cloud NAT |

The VM has no public IP address. Administrative access is performed through IAP.

## Technology Stack

| Technology | Purpose |
|---|---|
| Terraform | Infrastructure provisioning |
| Ansible | Server configuration and software installation |
| Google Cloud Platform | Cloud infrastructure |
| Docker | Container runtime |
| Nginx | Web server |
| GitHub Actions | CI/CD automation |
| Workload Identity Federation | Secure GitHub-to-GCP authentication |
| OS Login | Centralized SSH identity management |
| Cloud NAT | Outbound internet connectivity |

## Project Structure

```text
cloud-infrastructure-automation/
│
├── .github/
│   └── workflows/
│       ├── terraform-ci.yml
│       ├── terraform-cd.yml
│       ├── ansible-ci.yml
│       └── ansible-cd.yml
│
├── terraform/
│   ├── bootstrap/
│   ├── environments/
│   │   ├── dev/
│   │   └── prod/
│   └── modules/
│       ├── iam/
│       ├── network/
│       └── ...
│
├── ansible/
│   ├── inventory/
│   │   ├── hosts.yml
│   │   └── hosts-ci.yml
│   ├── playbooks/
│   │   ├── install_docker.yml
│   │   └── install_nginx.yml
│   ├── roles/
│   │   └── docker/
│   └── ansible.cfg
│
├── docs/
│
├── .gitignore
└── README.md
```

## CI/CD Workflows

The project uses separate pipelines for infrastructure provisioning and server configuration.

### 1. Terraform CI

Triggered by changes to Terraform files.

Responsibilities:
- Check Terraform formatting.
- Initialize Terraform without accessing the remote backend.
- Validate Terraform configuration.

### 2. Terraform CD

Automates infrastructure deployment.

Responsibilities:
- Authenticate to GCP through Workload Identity Federation.
- Initialize the remote Terraform backend.
- Generate and save an execution plan.
- Upload the Terraform plan as a workflow artifact.
- Apply the plan after approval through the GitHub `dev` environment.

### 3. Ansible CI

Triggered by changes to Ansible files.

Responsibilities:
- Install Ansible.
- Validate Docker installation playbook syntax.
- Validate Nginx installation playbook syntax.

### 4. Ansible CD

Automates server configuration.

Responsibilities:
- Authenticate to GCP using GitHub OIDC.
- Generate a temporary SSH key.
- Register the public key in OS Login.
- Establish an SSH connection through IAP.
- Install and configure Docker.
- Install and configure Nginx.

Both Terraform and Ansible CI/CD workflows have been successfully executed.

## Security Architecture

Security is an important part of this project.

### Workload Identity Federation

GitHub Actions authenticates to Google Cloud using OpenID Connect (OIDC) and Workload Identity Federation.

This avoids storing long-lived GCP service account JSON keys in GitHub Secrets.

### IAM and Service Accounts

A dedicated Terraform service account is used for automated infrastructure operations.

IAM permissions control access to cloud resources and administrative operations.

### Private VM Access

The virtual machine does not expose a public IP address.

IAP provides secure administrative access without exposing SSH directly to the internet.

### OS Login and SSH

OS Login centralizes SSH identity management.

Ansible CD generates a temporary SSH key for each deployment and registers its public key with a limited lifetime.

### Cloud NAT

Cloud NAT allows the private VM to access external package repositories without requiring a public IP address.

## Getting Started

### Prerequisites

Install the following tools:

- Terraform
- Google Cloud CLI (`gcloud`)
- Ansible
- Git
- Python

You also need:
- A Google Cloud project with billing enabled.
- Appropriate GCP IAM permissions.
- A GitHub repository.
- A configured Workload Identity Federation provider.

### Clone the repository

```bash
git clone git@github.com:mnajimi10/cloud-infrastructure-automation.git

cd cloud-infrastructure-automation
```

### Authenticate to Google Cloud

```bash
gcloud auth login

gcloud config set project cloudinfrastructureautomation
```

### Terraform validation

```bash
cd terraform/environments/dev

terraform init

terraform fmt -recursive

terraform validate

terraform plan -var-file="dev.tfvars"
```

**Note:** The Terraform backend and environment variables must be configured before running these commands.

### Ansible validation

```bash
cd ../../../ansible

ansible-playbook \
  -i inventory/hosts.yml \
  playbooks/install_docker.yml \
  --syntax-check

ansible-playbook \
  -i inventory/hosts.yml \
  playbooks/install_nginx.yml \
  --syntax-check
```

For actual deployment, configure GCP authentication, SSH access, IAP, and the required inventory first.

## Key Engineering Decisions

| Decision | Reason |
|---|---|
| Terraform instead of manual provisioning | Reproducible and version-controlled infrastructure |
| Ansible for server configuration | Separation between infrastructure and software configuration |
| Private VM without public IP | Reduced external attack surface |
| IAP instead of direct SSH exposure | Secure administrative connectivity |
| Cloud NAT | Outbound internet access for private workloads |
| Workload Identity Federation | Keyless GitHub Actions authentication |
| Separate CI and CD pipelines | Validation separated from deployment |
| Temporary SSH keys | Reduced lifetime of SSH credentials |

## Future Improvements

- Implement centralized logging and monitoring.
- Add Prometheus and Grafana.
- Configure alerting and infrastructure health checks.
- Improve IAM permissions using least privilege.
- Add automated infrastructure drift detection.
- Extend Terraform and Ansible test coverage.
- Improve deployment rollback and recovery procedures.

## Author

**Mimoune Najimi**

AI & Data Engineer | Cloud & DevOps Enthusiast

- GitHub: [@mnajimi10](https://github.com/mnajimi10)
- Portfolio: [mnajimi.com](https://mnajimi.com)
- LinkedIn: [Mimoune Najimi](https://www.linkedin.com/in/mimoune-najimi/)

---

*This project is part of my hands-on learning journey in Cloud Engineering, Infrastructure as Code, and DevOps automation.*