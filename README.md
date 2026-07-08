# AWS Infrastructure Deployment with Terraform

Multi-tier AWS environment provisioned with Terraform IaC, covering VPC design, EC2 deployment, RDS backend, remote state management, and reusable modules.

## Architecture

```
Internet → Internet Gateway → VPC (10.0.0.0/16)
                               ├── Public Subnet AZ1 → EC2 + Elastic IP
                               └── Public Subnet AZ2 → EC2 + Elastic IP
                                                            ↓
                                                       RDS MySQL
                                                   (EC2 SG access only)
```

## Repository Structure

```
aws-terraform-infrastructure/
├── terraform-aws-setup/                          # Provider and backend configuration
├── terraform-aws-modules/                        # Reusable VPC, EC2, RDS modules
├── terraform-advanced/                           # Workspaces, data sources, provisioners
├── terraform-state/                              # S3 remote state + DynamoDB locking
├── terraform-configs-debugging/                  # Configuration patterns and fixes
├── aws-deployments-with-terraform-automation/    # Automated deployment scripts
└── final-project/                                # Complete deployable environment
    ├── main.tf
    ├── variables.tf
    ├── outputs.tf
    └── modules/
        ├── vpc/
        ├── compute/
        └── database/
```

## Usage

```bash
git clone https://github.com/mimii020/aws-terraform-infrastructure.git
cd aws-terraform-infrastructure/final-project

terraform init
terraform plan
terraform apply
terraform destroy
```

## Stack

Terraform · AWS (EC2, VPC, RDS, S3, IAM, Internet Gateway, Elastic IP)

---
· [LinkedIn](https://linkedin.com/in/imen-abidi)
