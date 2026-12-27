resource "aws_security_group" "private_vm" {
  name        = "${var.project_name}-private-vm-sg"
  description = "Security group for private Windows EC2"
  vpc_id      = module.vpc.vpc_id

  tags = {
    Name = "${var.project_name}-private-vm-sg"
  }
}
resource "aws_vpc_security_group_egress_rule" "vm_ssm_https" {
  security_group_id = aws_security_group.private_vm.id

  referenced_security_group_id = aws_security_group.ssm_endpoints.id

  ip_protocol = "tcp"
  from_port   = 443
  to_port     = 443

  description = "Allow HTTPS from EC2 to SSM endpoints"
}