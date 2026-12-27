# Terraform AWS Infrastructure

## Project Overview

A hands-on DevOps project deploying AWS infrastructure with Terraform. The goal is to learn
infrastructure-as-code, AWS networking, IAM, EC2, S3, and SSM through a real working environment.

## Technologies

- Terraform >= 1.5.0
- AWS Provider ~> 6.0
- AWS CLI
- Git and GitHub
- Kiro AI
- Windows (development machine)

## Infrastructure

| Component | Details |
|---|---|
| Region | `ap-south-1` (Mumbai) |
| VPC | `10.0.0.0/16`, DNS support and hostnames enabled |
| Private subnet | `10.0.2.0/24` in `ap-south-1a`, no public IPs |
| EC2 instance | Windows Server 2022, `t3.micro`, private subnet |
| Access method | AWS SSM Session Manager (no RDP, no public IP) |
| IAM | Role with `AmazonSSMManagedInstanceCore` policy |
| VPC endpoints | `ssm` and `ssmmessages` interface endpoints |
| S3 | Reusable module with versioning, AES-256 encryption, public access blocked |

## Repository Structure

```
terraform-aws-infrastructure/
├── .gitignore
├── COMMANDS.md              # Full learning journal with commands and explanations
├── README.md                # This file
├── environments/
│   └── dev/
│       ├── providers.tf     # Terraform and AWS provider version constraints
│       ├── variables.tf     # Input variable declarations
│       ├── mumbai.tfvars    # Variable values for ap-south-1 (git-ignored)
│       ├── main.tf          # VPC module call
│       ├── ec2.tf           # Windows EC2 module call and AMI data source
│       ├── security.tf      # EC2 security group and egress rule
│       ├── ssm.tf           # SSM VPC endpoints and endpoint security group
│       ├── iam.tf           # IAM role and instance profile for SSM
│       └── outputs.tf       # Output values (VPC ID, instance ID, private IP)
└── modules/
    ├── vpc/                 # VPC, private subnet, route table
    ├── ec2/                 # EC2 instance
    └── s3/                  # S3 bucket with versioning, encryption, public access block
```

## Modules

### VPC (`modules/vpc`)

Creates a VPC, a private subnet, and a route table with no internet route.

| Input | Description |
|---|---|
| `vpc_cidr` | CIDR block for the VPC |
| `subnet_cidr` | CIDR block for the private subnet |
| `availability_zone` | AZ for the subnet |
| `project_name` | Prefix for resource name tags |

### EC2 (`modules/ec2`)

Creates an EC2 instance with configurable AMI, instance type, subnet, and security groups.

| Input | Description |
|---|---|
| `ami_id` | AMI to use (passed from a data source) |
| `instance_type` | EC2 instance type |
| `subnet_id` | Subnet to place the instance in |
| `security_group_ids` | List of security group IDs |
| `instance_name` | Name tag |
| `iam_instance_profile` | IAM instance profile for SSM |

### S3 (`modules/s3`)

Creates a private S3 bucket with AES-256 encryption, public access blocked, and optional versioning.

| Input | Default | Description |
|---|---|---|
| `bucket_name` | — | Globally unique bucket name |
| `project_name` | — | Used in the `Project` tag |
| `environment` | `"dev"` | Used in the `Environment` tag |
| `versioning_enabled` | `false` | Enable object versioning |

**Security defaults applied to every bucket:**

- All four public access block settings enabled.
- AES-256 server-side encryption.

## Quick Start

```bash
# 1. Configure AWS CLI
aws configure --profile terraform-student

# 2. Enter the dev environment
cd environments/dev

# 3. Initialise Terraform
terraform init

# 4. Preview changes
terraform plan -var-file="mumbai.tfvars"

# 5. Deploy
terraform apply -var-file="mumbai.tfvars"
```

## Connecting to the Windows Instance

After apply, connect through SSM Session Manager — no RDP port or public IP required:

```bash
aws ssm start-session \
  --target <instance-id> \
  --profile terraform-student \
  --region ap-south-1
```

Or use **AWS Console → EC2 → Instances → Connect → Session Manager**.

## Cleanup

```bash
terraform destroy -var-file="mumbai.tfvars"
```

## Project Status

| Phase | Status |
|---|---|
| Git and GitHub setup | Complete |
| AWS authentication | Complete |
| Terraform basics | Complete |
| VPC module | Complete |
| EC2 module | Complete |
| SSM Session Manager | Complete |
| S3 module | Complete |
| Terraform import | Planned |
| Cleanup | On demand |

## Learning Documentation

See [COMMANDS.md](COMMANDS.md) for every command used in this project, with detailed explanations
and the reasoning behind each step.
