# DevOps Learning Journal

## Project: Terraform AWS Infrastructure

### Objective

Learn Infrastructure as Code using Terraform, AWS, Git,
GitHub and Kiro AI.

### Planned Infrastructure

- Windows Server EC2
- VPC and networking
- Security groups
- S3 bucket created manually and imported into Terraform

---

# Phase 1: Git and GitHub

## 1. Verify Git installation

```bash
git --version
```

**Purpose:** Checks whether Git is installed.

**Expected result:** Displays the installed Git version.

## 2. Configure Git username

```bash
git config --global user.name "Saumya"
```

**Purpose:** Sets the author name for Git commits.

## 3. Configure Git email

```bash
git config --global user.email "YOUR_GITHUB_EMAIL"
```

**Purpose:** Associates commits with an email address.

## 4. Check current directory

```bash
pwd
```

**Purpose:** Displays the current working directory.

## 5. Create project folder

```bash
mkdir -p ~/terraform-aws-infrastructure
```

**Purpose:** Creates the local project directory.

## 6. Enter project directory

```bash
cd ~/terraform-aws-infrastructure
```

**Purpose:** Changes the working directory.

## 7. Initialize Git

```bash
git init
```

**Purpose:** Creates a local Git repository.

## 8. Rename branch

```bash
git branch -M main
```

**Purpose:** Sets the primary branch name to main.

## 9. Connect GitHub repository

```bash
git remote add origin https://github.com/saumyaranjanray-stack/terraform-aws-infrastructure.git
```

**Purpose:** Connects the local repository to GitHub.

## 10. Check remote

```bash
git remote -v
```

**Purpose:** Displays configured remote repository URLs.

## 11. Check file status

```bash
git status
```

**Purpose:** Shows tracked, modified, staged and untracked files.

## 12. Stage project files

```bash
git add README.md .gitignore COMMANDS.md
```

**Purpose:** Prepares selected files for committing.

## 13. Create commit

```bash
git commit -m "Initialize Terraform AWS infrastructure project"
```

**Purpose:** Saves a snapshot of staged changes.

## 14. Push to GitHub

```bash
git push -u origin main
```

**Purpose:** Uploads commits to GitHub and sets the upstream branch.

---

# Phase 2: AWS CLI Authentication

Status: Not started.

Commands and explanations will be added after completion.

---

# Phase 3: Terraform Configuration

Status: Not started.

---

# Phase 4: AWS Networking

Status: Not started.

---

# Phase 5: Windows EC2 Deployment

Status: Not started.

---

# Phase 6: S3 Bucket Terraform Import

Status: Not started.

---

# Phase 7: Infrastructure Cleanup

Status: Not started.