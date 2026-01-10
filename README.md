# Terraform + Ansible Deployment

## Overview
This project demonstrates a real-world Infrastructure as Code (IaC) and configuration management workflow using **Terraform** and **Ansible**.

Terraform is used to provision AWS infrastructure with a **remote S3 backend and DynamoDB state locking**, while Ansible is used to configure the provisioned EC2 instance and deploy a simple web application.

The project intentionally separates infrastructure provisioning from configuration management to reflect real production practices.

---

## Architecture
- AWS VPC with one public subnet
- Internet Gateway and public routing
- Security Group allowing:
  - SSH (port 22) from a restricted IP
  - HTTP (port 80) from anywhere
- EC2 instance (Ubuntu 22.04)
- S3 bucket
- Terraform remote backend (S3 + DynamoDB)
- Ansible role to install and configure Nginx

---

## Prerequisites

### Local Environment
- AWS account
- AWS CLI (configured with credentials)
- Terraform >= 1.5
- Ansible
- Git
- SSH key pair created in AWS EC2
- Linux / WSL recommended for Ansible execution

### AWS Requirements
- IAM permissions to manage:
  - EC2
  - VPC
  - S3
  - DynamoDB
  - IAM (basic roles)

---

## One-Time Backend Setup (Manual)

Terraform state is stored remotely using AWS S3 with DynamoDB locking.

### S3 State Bucket
- Block public access: **Enabled**
- Versioning: **Enabled**
- Encryption: **Enabled**

### DynamoDB Table
- Table name: `terraform-locks`
- Partition key: `LockID` (String)

This backend is created manually one time and reused by Terraform.

---

## Project Structure

```
├── terraform/
│ ├── backend.tf
│ ├── main.tf
│ ├── providers.tf
│ ├── variables.tf
│ ├── outputs.tf
│ ├── inventory.tf
│ └── modules/
│ ├── networking/
│ ├── security/
│ ├── ec2/
│ └── s3/
├── ansible/
│ ├── inventory/
│ │ └── hosts.ini.example
│ ├── playbooks/
│ │ └── site.yml
│ └── roles/
│ └── web/
│ ├── tasks/
│ ├── handlers/
│ └── templates/
├── README.md
└── .gitignore
```

---

## Terraform Explanation

### Terraform Responsibilities
- Provision all AWS infrastructure
- Use a **remote backend** for shared state
- Use **modules** for clean separation of concerns
- Generate an Ansible inventory file automatically

### Terraform Modules
- **networking**: VPC, subnet, internet gateway, routing
- **security**: Security group rules
- **ec2**: EC2 instance and SSH key association
- **s3**: Application S3 bucket (not backend)

### Remote State
Terraform uses:
- S3 for state storage
- DynamoDB for state locking

This prevents concurrent state corruption and matches production patterns.

---

## Ansible Explanation

### Ansible Responsibilities
- Configure the EC2 instance after provisioning
- Install Nginx
- Deploy a templated `index.html`
- Enable and start the web service

### Inventory Automation
Terraform generates `ansible/inventory/hosts.ini` automatically using the `local` provider.

The generated inventory is **gitignored** to avoid committing environment-specific or sensitive paths.

An example inventory file (`hosts.ini.example`) is committed for documentation.

---

## Deployment Steps

### 1. Clone Repository
```bash
git clone https://github.com/luchenzo7/Terraform-Ansible-Deployment.git
cd Terraform-Ansible-Deployment
```
### 2. Configure Terraform Variables

Create a local terraform.tfvars file (not committed):
```h
project_name = "tc3"
aws_region   = "us-east-1"

allowed_ssh_cidr      = "YOUR_PUBLIC_IP/32"
key_name              = "YOUR_EC2_KEYPAIR_NAME"
challenge_bucket_name = "your-unique-bucket-name"
ansible_private_key_path = "~/.ssh/your-key.pem"
```
### 3. Provision Infrastructure
```bash
cd terraform
terraform init
terraform plan
terraform apply
```
Terraform will automatically generate the Ansible inventory file.
### 4. Configure Server with Ansible
```bash
cd ../ansible
ansible-playbook -i inventory/hosts.ini playbooks/site.yml
```
### 5. Verify Deployment
Open a browser and visit:
```cpp
http://<EC2_PUBLIC_IP>/
```
You should see a Hello, World! page with hostname and deployment timestamp.
## Troubleshooting
- SSH issues:
  - Ensure correct SSH username (ubuntu)
  - Ensure key permissions: chmod 400 key.pem
- Ansible fails to connect:
  - Confirm security group allows SSH from your IP
  - Confirm inventory file is up to date
- Terraform backend errors:
  - Verify S3 bucket and DynamoDB table exist
  - Ensure correct region configuration
- WSL setup issues:
  - Terraform and AWS CLI must be installed inside WSL
  - Ansible runs best in Linux/WSL environments
## Cleanup
To destroy all provisioned infrastructure:
```bash
cd terraform
terraform destroy
```
**Note:**
The Terraform backend S3 bucket and DynamoDB table remain intact, as they are shared infrastructure.
## Key Takeaways
- Separation of infrastructure (Terraform) and configuration (Ansible)
- Remote state with locking for safety
- Modular Terraform design
- Automated handoff between Terraform and Ansible
- Production-style workflow