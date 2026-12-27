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

### Infrastructure Plan

1. Deploy a Windows Server EC2 instance using Terraform.
2. Create VPC networking using Terraform.
3. Configure security groups.
4. Create an S3 bucket manually using AWS Console.
5. Import the existing S3 bucket into Terraform.
6. Manage infrastructure code using GitHub.
7. Destroy test resources to conserve AWS credits.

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

Status: Not started.

Topics:
- IAM
- Authentication
- Authorization
- AWS CLI configuration
- Security credentials

---

# PHASE 3: TERRAFORM BASICS

Status: Not started.

Topics:
- Providers
- Resources
- Variables
- Outputs
- Terraform state
- Terraform lifecycle

---

# PHASE 4: AWS NETWORKING

Status: Not started.

Topics:
- VPC
- Subnets
- Internet Gateway
- Route Tables
- Security Groups

---

# PHASE 5: WINDOWS EC2

Status: Not started.

Topics:
- Windows Server AMI
- EC2 instance types
- RDP access
- Key pairs
- Terraform EC2 resources

---

# PHASE 6: TERRAFORM IMPORT

Status: Not started.

Topics:
- S3 bucket creation using AWS Console
- Terraform import
- Terraform state
- Resource reconciliation

---

# PHASE 7: CLEANUP

Status: Not started.

Topics:
- Terraform destroy
- AWS cost monitoring
- Resource cleanup