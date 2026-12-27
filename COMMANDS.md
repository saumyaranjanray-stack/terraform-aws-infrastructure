# DevOps Learning Journal

## Project: Terraform AWS Infrastructure

### Project Owner
Saumya

### GitHub Repository
https://github.com/saumyaranjanray-stack/terraform-aws-infrastructure

## Project Objective

Learn DevOps through a hands-on AWS infrastructure project.

### Technologies

- Git
- GitHub
- Git Bash
- Kiro AI
- Terraform
- AWS CLI
- Amazon EC2
- Amazon S3
- AWS VPC
- AWS IAM
- AWS SSM (Systems Manager)

### Infrastructure Plan

1. Deploy a Windows Server EC2 instance using Terraform.
2. Create VPC networking using Terraform.
3. Configure security groups.
4. Set up SSM Session Manager access (no RDP, no public IP).
5. Create an S3 bucket using the reusable S3 module.
6. Import an existing S3 bucket into Terraform state.
7. Manage infrastructure code using GitHub.
8. Destroy test resources to conserve AWS credits.

---

# PHASE 1: GIT AND GITHUB

## 1. Verify Git installation

```bash
git --version
```

### Explanation

- `git`: Invokes Git.
- `--version`: Displays the installed version.

### Why?

Confirms Git is installed and accessible from the terminal.

---

## 2. Configure Git username

```bash
git config --global user.name "Saumya"
```

### Explanation

- `config`: Manages Git settings.
- `--global`: Applies the setting to the current user's repositories.
- `user.name`: Author name recorded in commits.

### Why?

Git needs author information when creating commits.

---

## 3. Configure Git email

```bash
git config --global user.email "YOUR_GITHUB_EMAIL"
```

### Why?

Associates commits with an author email.

Use your verified GitHub email or GitHub-provided noreply email.

---

## 4. Verify Git configuration

```bash
git config --global --list
```

### Why?

Displays the current user's global Git settings.

---

## 5. Check current directory

```bash
pwd
```

### Explanation

`pwd` means Print Working Directory.

### Why?

Confirms the current terminal location.

---

## 6. Create project folder

```bash
mkdir -p ~/terraform-aws-infrastructure
```

### Explanation

- `mkdir`: Make directory.
- `-p`: Create parent directories if needed and avoid errors
  when the target directory already exists.
- `~`: Home directory.

### Why?

Keeps project files organized.

---

## 7. Enter project folder

```bash
cd ~/terraform-aws-infrastructure
```

### Explanation

`cd` means Change Directory.

### Why?

Git and Terraform commands operate relative to the current directory.

---

## 8. Initialize Git

```bash
git init
```

### Why?

Creates a local Git repository.

Git creates a hidden `.git` directory containing repository metadata.

---

## 9. Rename the primary branch

```bash
git branch -M main
```

### Explanation

- `branch`: Manages branches.
- `-M`: Force-renames the current branch.
- `main`: New branch name.

### Why?

Uses `main` as the primary development branch.

### Difference between -m and -M

- `git branch -m`: Rename safely.
- `git branch -M`: Force-rename.

---

## 10. Connect GitHub repository

```bash
git remote add origin https://github.com/saumyaranjanray-stack/terraform-aws-infrastructure.git
```

### Explanation

- `remote`: Manages remote repositories.
- `add`: Registers a new remote.
- `origin`: Conventional remote name.
- URL: Location of the GitHub repository.

### Why?

Connects the local Git repository to GitHub.

---

## 11. Verify remote configuration

```bash
git remote -v
```

### Explanation

- `remote`: Manages remotes.
- `-v`: Verbose output.

### Why?

Displays configured remote URLs for fetching and pushing.

---

## 12. Check repository status

```bash
git status
```

### Why?

Shows:
- Current branch
- Untracked files
- Modified files
- Staged changes

---

## 13. Stage project files

```bash
git add README.md .gitignore COMMANDS.md
```

### Explanation

- `add`: Updates the staging area.
- File names: Specific files to stage.

### Why?

Selects the changes that should be included in the next commit.

---

## 14. Commit project files

```bash
git commit -m "Add project documentation and Git learning journal"
```

### Explanation

- `commit`: Records staged changes.
- `-m`: Supplies the commit message.
- Quoted text: Describes the changes.

### Why?

Creates a permanent snapshot in local Git history.

---

## 15. Push to GitHub

```bash
git push -u origin main
```

### Explanation

- `push`: Uploads local commits.
- `-u`: Sets the upstream tracking branch.
- `origin`: Remote repository.
- `main`: Branch to push.

### Why?

Publishes local commits to GitHub.

### Benefit of -u

After setting the upstream, future commands can usually be:

```bash
git push
git pull
```

---

## 16. Check commit history

```bash
git log --oneline
```

### Explanation

- `log`: Displays commit history.
- `--oneline`: Shows each commit in a compact format.

### Why?

Helps review project changes over time.

---

# PHASE 1: TROUBLESHOOTING

## Error: Author identity unknown

### Cause

Git username or email was not configured.

### Solution

```bash
git config --global user.name "Saumya"
git config --global user.email "YOUR_GITHUB_EMAIL"
```

### Learning

Git author identity and GitHub authentication are separate concepts.

---

# PHASE 2: AWS AUTHENTICATION

## 1. Create a dedicated IAM user for Terraform

In the AWS Console:

1. Go to **IAM → Users → Create user**.
2. Username: `terraform-student`.
3. Attach the policy: `AdministratorAccess` (for learning; scope down in production).
4. Under **Security credentials**, create an **Access key** of type *CLI*.
5. Download the CSV — it contains the Access Key ID and Secret Access Key.

### Why?

Using a dedicated IAM user instead of root credentials follows the least-privilege principle.

---

## 2. Configure AWS CLI profile

```bash
aws configure --profile terraform-student
```

Provide when prompted:

```
AWS Access Key ID:     <your access key>
AWS Secret Access Key: <your secret key>
Default region name:   ap-south-1
Default output format: json
```

### Explanation

- `configure`: Opens the interactive configuration wizard.
- `--profile terraform-student`: Saves credentials under a named profile
  instead of the default profile.

### Why?

Named profiles let you manage multiple AWS accounts or IAM users from the same machine.

---

## 3. Verify authentication

```bash
aws sts get-caller-identity --profile terraform-student
```

### Explanation

- `sts`: AWS Security Token Service.
- `get-caller-identity`: Returns the IAM user or role the credentials belong to.
- `--profile terraform-student`: Uses the named profile.

### Expected output

```json
{
    "UserId": "AIDA...",
    "Account": "123456789012",
    "Arn": "arn:aws:iam::123456789012:user/terraform-student"
}
```

### Why?

Proves the credentials are valid before running Terraform.

---

## 4. List available AWS regions

```bash
aws ec2 describe-regions --output table --profile terraform-student
```

### Why?

Shows all enabled AWS regions. This project deploys to `ap-south-1` (Mumbai).

---

# PHASE 3: TERRAFORM BASICS

## Project structure

```
terraform-aws-infrastructure/
├── .gitignore
├── COMMANDS.md
├── README.md
├── environments/
│   └── dev/
│       ├── providers.tf      # Terraform and provider version constraints
│       ├── variables.tf      # Input variable declarations
│       ├── mumbai.tfvars     # Variable values for ap-south-1
│       ├── main.tf           # VPC module call
│       ├── ec2.tf            # Windows EC2 module call and AMI data source
│       ├── security.tf       # EC2 security group and egress rule
│       ├── ssm.tf            # SSM endpoints and endpoint security group
│       ├── iam.tf            # IAM role and instance profile for SSM
│       └── outputs.tf        # Output values
└── modules/
    ├── vpc/
    │   ├── main.tf           # VPC, subnet, route table
    │   ├── variables.tf
    │   └── outputs.tf
    ├── ec2/
    │   ├── main.tf           # aws_instance resource
    │   ├── variables.tf
    │   └── outputs.tf
    └── s3/
        ├── main.tf           # S3 bucket, versioning, encryption, public access block
        ├── variables.tf
        └── outputs.tf
```

---

## 1. Install Terraform

Download from https://developer.hashicorp.com/terraform/install and add it to PATH.

Verify installation:

```bash
terraform version
```

### Why?

Confirms Terraform is installed and accessible.

---

## 2. Initialize the working directory

```bash
cd environments/dev
terraform init
```

### Explanation

- `init`: Downloads the required providers and resolves module sources.

### What it creates

- `.terraform/` directory containing the downloaded AWS provider binary.
- `.terraform.lock.hcl` recording the exact provider version selected.

### Why?

Must run once before any other Terraform command, and again whenever providers or modules change.

---

## 3. Format code

```bash
terraform fmt -recursive
```

### Explanation

- `fmt`: Rewrites Terraform files to the canonical style.
- `-recursive`: Processes subdirectories as well.

### Why?

Keeps code readable and consistent.

---

## 4. Validate configuration

```bash
terraform validate
```

### Why?

Checks for syntax errors and internal consistency without calling AWS.

---

## 5. Preview infrastructure changes

```bash
terraform plan -var-file="mumbai.tfvars"
```

### Explanation

- `plan`: Computes what changes will be made.
- `-var-file`: Loads variable values from the specified file.

### Why?

Shows exactly what Terraform will create, change, or destroy before you commit to it.

### Reading plan output

| Symbol | Meaning             |
|--------|---------------------|
| `+`    | Resource will be created |
| `~`    | Resource will be updated in place |
| `-`    | Resource will be destroyed |
| `-/+`  | Resource will be replaced |

---

## 6. Apply infrastructure

```bash
terraform apply -var-file="mumbai.tfvars"
```

### Explanation

- `apply`: Executes the plan and creates or updates real AWS resources.

### What happens

1. Terraform shows the plan again.
2. You type `yes` to confirm.
3. Terraform calls AWS APIs and creates resources.
4. State is saved to `terraform.tfstate`.

### Why?

Deploys infrastructure defined in the configuration files.

---

## 7. Apply without interactive prompt

```bash
terraform apply -var-file="mumbai.tfvars" -auto-approve
```

### Why?

Useful in automated pipelines where interactive input is not available.

---

## 8. Inspect the state

```bash
terraform show
```

### Why?

Displays all resources currently tracked in the state file.

---

## 9. List resources in state

```bash
terraform state list
```

### Why?

Shows a compact list of every resource Terraform is managing.

---

## 10. View outputs

```bash
terraform output
```

### Why?

Prints the values declared in `outputs.tf` after a successful apply.

---

## 11. Destroy infrastructure

```bash
terraform destroy -var-file="mumbai.tfvars"
```

### Why?

Removes all resources managed by this configuration from AWS.

Use this to stop incurring charges on test environments.

---

# PHASE 4: AWS NETWORKING (VPC MODULE)

## What the VPC module creates

| Resource | Name | Purpose |
|---|---|---|
| `aws_vpc` | `student-windows-vpc` | Isolated network with CIDR `10.0.0.0/16` |
| `aws_subnet` | `student-windows-private-subnet` | Private subnet `10.0.2.0/24` in `ap-south-1a` |
| `aws_route_table` | `student-windows-private-rt` | Route table with no internet route |
| `aws_route_table_association` | — | Associates the subnet with the route table |

### Key settings

- `enable_dns_support = true` and `enable_dns_hostnames = true`: Required for VPC endpoints to resolve private DNS names.
- `map_public_ip_on_launch = false`: No public IP assigned to instances in this subnet.
- No Internet Gateway: The subnet is fully private.

### Module location

`modules/vpc/`

### How it is called

In `environments/dev/main.tf`:

```hcl
module "vpc" {
  source = "../../modules/vpc"

  vpc_cidr          = var.vpc_cidr
  subnet_cidr       = var.private_subnet_cidr
  availability_zone = var.availability_zone
  project_name      = var.project_name
}
```

### Variable values (`mumbai.tfvars`)

```hcl
vpc_cidr            = "10.0.0.0/16"
private_subnet_cidr = "10.0.2.0/24"
availability_zone   = "ap-south-1a"
```

---

# PHASE 5: WINDOWS EC2

## What is deployed

A Windows Server 2022 EC2 instance in the private subnet, with no public IP and no RDP port open. Access is provided exclusively through AWS SSM Session Manager.

## Resources created

| Resource | Name | Purpose |
|---|---|---|
| `data.aws_ami` | — | Fetches the latest Windows Server 2022 AMI from Amazon |
| `module.windows_vm` | `student-windows-vm-01` | The EC2 instance |
| `aws_security_group` | `student-windows-private-vm-sg` | Attached to EC2; allows only HTTPS to SSM endpoints |
| `aws_vpc_security_group_egress_rule` | — | Permits port 443 egress to the SSM endpoint SG |

## AMI data source

In `environments/dev/ec2.tf`:

```hcl
data "aws_ami" "windows" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["Windows_Server-2022-English-Full-Base-*"]
  }

  filter {
    name   = "architecture"
    values = ["x86_64"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}
```

### Why use a data source instead of a hardcoded AMI ID?

AMI IDs differ per region. A data source queries the current region at plan time and always retrieves the latest patched image.

## EC2 module

### Module location

`modules/ec2/`

### Input variables

| Variable | Value | Purpose |
|---|---|---|
| `ami_id` | From data source | Windows Server 2022 image |
| `instance_type` | `t3.micro` | Low-cost instance for learning |
| `subnet_id` | From VPC module output | Places instance in private subnet |
| `security_group_ids` | From `aws_security_group.private_vm` | Restricts traffic |
| `instance_name` | `student-windows-vm-01` | Name tag |
| `iam_instance_profile` | From IAM module | Grants SSM permissions |

### Key settings

```hcl
associate_public_ip_address = false
```

No public IP is assigned. The instance is not reachable from the internet.

---

# PHASE 5: SSM SESSION MANAGER ACCESS

## Why SSM instead of RDP?

| Approach | Requires public IP | Requires open port | Secure |
|---|---|---|---|
| RDP over internet | Yes | TCP 3389 | No |
| RDP via VPN/Bastion | No | TCP 3389 on internal SG | Moderate |
| SSM Session Manager | No | None (HTTPS outbound only) | Yes |

SSM Session Manager uses the SSM agent already installed on Windows Server AMIs to open a session through AWS-managed VPC endpoints. No inbound ports are needed.

## Resources created

In `environments/dev/ssm.tf`:

| Resource | Name | Purpose |
|---|---|---|
| `aws_security_group` | `student-windows-ssm-endpoints-sg` | Attached to VPC endpoints |
| `aws_vpc_security_group_ingress_rule` | — | Allows port 443 from EC2 SG |
| `aws_vpc_endpoint` (ssm) | — | Private path to SSM service |
| `aws_vpc_endpoint` (ssmmessages) | — | Private path for session channels |

### Why two VPC endpoints?

- `ssm`: Registers the instance and receives commands.
- `ssmmessages`: Carries the interactive session traffic.

Both require `private_dns_enabled = true` so the SSM agent resolves the standard AWS endpoint hostnames to private IPs inside the VPC.

## IAM resources

In `environments/dev/iam.tf`:

| Resource | Name | Purpose |
|---|---|---|
| `aws_iam_role` | `student-windows-ssm-role` | Allows EC2 to assume it |
| `aws_iam_role_policy_attachment` | — | Attaches `AmazonSSMManagedInstanceCore` policy |
| `aws_iam_instance_profile` | `student-windows-ssm-profile` | Attached to the EC2 instance |

### AmazonSSMManagedInstanceCore policy

Grants the minimum permissions the SSM agent needs: register the instance, open sessions, and write session logs.

## Starting a session

After `terraform apply`, use the AWS CLI:

```bash
aws ssm start-session \
  --target <instance-id> \
  --profile terraform-student \
  --region ap-south-1
```

Or open the **AWS Console → EC2 → Instances → Connect → Session Manager**.

---

# PHASE 6: S3 MODULE

## Module location

`modules/s3/`

## What the module creates

| Resource | Purpose |
|---|---|
| `aws_s3_bucket` | The S3 bucket |
| `aws_s3_bucket_versioning` | Enables or suspends object versioning |
| `aws_s3_bucket_server_side_encryption_configuration` | AES-256 encryption at rest |
| `aws_s3_bucket_public_access_block` | Blocks all public access |

## Module files

### `modules/s3/variables.tf`

| Variable | Type | Default | Purpose |
|---|---|---|---|
| `bucket_name` | string | — | Globally unique bucket name |
| `project_name` | string | — | Used in the `Project` tag |
| `environment` | string | `"dev"` | Used in the `Environment` tag |
| `versioning_enabled` | bool | `false` | Toggle versioning on/off |

### `modules/s3/outputs.tf`

| Output | Value |
|---|---|
| `bucket_id` | Bucket name |
| `bucket_arn` | Full ARN |
| `bucket_domain_name` | S3 regional domain name |

## How to use the module

Add the following block to `environments/dev/main.tf` (or a dedicated `s3.tf`):

```hcl
module "terraform_state_bucket" {
  source = "../../modules/s3"

  bucket_name        = "student-windows-tfstate-ap-south-1"
  project_name       = var.project_name
  environment        = "dev"
  versioning_enabled = true
}
```

Then run:

```bash
terraform init      # re-initializes to register the new module
terraform plan  -var-file="mumbai.tfvars"
terraform apply -var-file="mumbai.tfvars"
```

## Security defaults

Every bucket created by this module:

- Has **all public access blocked** (four settings).
- Uses **AES-256 server-side encryption** by default.
- Does not attach any bucket policy — add one separately when needed.

---

# PHASE 7: TERRAFORM IMPORT

## Scenario

You created an S3 bucket manually in the AWS Console before writing Terraform code. You now want Terraform to manage it.

## Steps

### 1. Write the Terraform resource block

Add the S3 module call or a bare `aws_s3_bucket` resource to your configuration:

```hcl
module "existing_bucket" {
  source       = "../../modules/s3"
  bucket_name  = "my-existing-bucket-name"
  project_name = var.project_name
}
```

### 2. Import the bucket into state

```bash
terraform import \
  -var-file="mumbai.tfvars" \
  module.existing_bucket.aws_s3_bucket.this \
  my-existing-bucket-name
```

### Explanation

- `import`: Reads the real AWS resource and adds it to the state file.
- First argument: Terraform resource address.
- Second argument: AWS resource ID (the bucket name for S3).

### 3. Run plan to reconcile

```bash
terraform plan -var-file="mumbai.tfvars"
```

Terraform will show any drift between the actual bucket configuration and what the module declares. Update the module inputs to match, then apply.

### Why import?

Avoids deleting and recreating the bucket (losing all existing objects) just to bring it under Terraform management.

---

# PHASE 8: CLEANUP

## Destroy all resources

```bash
terraform destroy -var-file="mumbai.tfvars"
```

Type `yes` when prompted. Terraform removes all managed resources from AWS in the correct dependency order.

## Check for leftover resources in AWS Console

After destroy, verify in the AWS Console that the following are gone:

- EC2 instances
- VPC and subnets
- VPC endpoints
- Security groups
- IAM roles and instance profiles
- S3 buckets (destroy does **not** delete non-empty buckets by default)

## Delete S3 bucket objects before destroy

If the S3 bucket contains objects, empty it first:

```bash
aws s3 rm s3://my-bucket-name --recursive --profile terraform-student
```

Then run `terraform destroy`.

## Monitor AWS costs

```bash
aws ce get-cost-and-usage \
  --time-period Start=2024-01-01,End=2024-01-31 \
  --granularity MONTHLY \
  --metrics BlendedCost \
  --profile terraform-student
```

---

# QUICK REFERENCE

## Daily workflow

```bash
# Navigate to working directory
cd environments/dev

# Check what will change
terraform plan -var-file="mumbai.tfvars"

# Apply changes
terraform apply -var-file="mumbai.tfvars"

# Commit and push
git add .
git commit -m "describe your change"
git push
```

## Terraform command summary

| Command | Purpose |
|---|---|
| `terraform init` | Download providers and modules |
| `terraform fmt -recursive` | Format all .tf files |
| `terraform validate` | Check syntax and logic |
| `terraform plan -var-file="mumbai.tfvars"` | Preview changes |
| `terraform apply -var-file="mumbai.tfvars"` | Deploy changes |
| `terraform output` | Show output values |
| `terraform show` | Show full state |
| `terraform state list` | List managed resources |
| `terraform import` | Import existing resource |
| `terraform destroy -var-file="mumbai.tfvars"` | Remove all resources |

## Git command summary

| Command | Purpose |
|---|---|
| `git status` | Show changed files |
| `git add .` | Stage all changes |
| `git commit -m "message"` | Commit staged changes |
| `git push` | Push to GitHub |
| `git log --oneline` | View commit history |
| `git diff` | Show unstaged changes |
