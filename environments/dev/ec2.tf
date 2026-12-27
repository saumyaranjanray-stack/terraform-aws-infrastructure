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

module "windows_vm" {
  source = "../../modules/ec2"

  ami_id               = data.aws_ami.windows.id
  instance_type        = "t3.micro"
  subnet_id            = module.vpc.private_subnet_id
  security_group_ids   = [aws_security_group.private_vm.id]
  instance_name        = "student-windows-vm-01"
  iam_instance_profile = aws_iam_instance_profile.ssm_profile.name
}