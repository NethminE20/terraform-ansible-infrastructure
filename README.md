# Terraform + Ansible Local Infrastructure Automation

An Infrastructure as Code (IaC) practice project that automates local Docker infrastructure provisioning with **Terraform** and container configuration with **Ansible**, validated by **GitHub Actions**.

## Technologies

- **Terraform** (reusable modules + `dev`, `qa`, `prod` environments)
- **Docker** (local Nginx containers & isolated bridge networks)
- **Ansible** (`community.docker.docker` connection plugin, roles, templates, handlers, health checks)
- **GitHub Actions** (Terraform fmt/validate & Ansible lint/syntax checks)

## Project Structure

```text
terraform-ansible-infrastructure/
├── .github/workflows/
│   ├── terraform-ci.yml
│   └── ansible-ci.yml
├── terraform/
│   ├── modules/
│   │   ├── docker_network/
│   │   └── nginx_container/
│   └── environments/
│       ├── dev/    # port 8080, 128 MB
│       ├── qa/     # port 8081, 256 MB
│       └── prod/   # port 8082, 512 MB
└── ansible/
    ├── ansible.cfg
    ├── inventory/hosts.yml
    ├── playbooks/site.yml
    └── roles/nginx_config/
```

## Prerequisites

- Linux (Ubuntu)
- Docker (or Docker Desktop)
- Terraform `>= 1.5.0`
- Ansible with `community.docker` collection

## Usage

### 1. Provision an environment with Terraform

Replace `dev` with `qa` or `prod` as needed:

```bash
terraform -chdir=terraform/environments/dev init
terraform -chdir=terraform/environments/dev plan
terraform -chdir=terraform/environments/dev apply
```

### 2. Configure the container with Ansible

```bash
cd ansible
ansible-playbook playbooks/site.yml --limit dev
```

Verify the running service:

- `dev`: `http://localhost:8080` and `http://localhost:8080/health`
- `qa`: `http://localhost:8081` and `http://localhost:8081/health`
- `prod`: `http://localhost:8082` and `http://localhost:8082/health`

### 3. Tear down

```bash
terraform -chdir=terraform/environments/dev destroy
```
