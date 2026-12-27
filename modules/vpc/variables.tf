variable "vpc_cidr" {
  description = "CIDR block for the VPC"
  type        = string
}

variable "subnet_cidr" {
  description = "CIDR block for the public subnet"
  type        = string
}

variable "availability_zone" {
  description = "AWS Availability Zone for the subnet"
  type        = string
}

variable "project_name" {
  description = "Project name used for AWS resource tags"
  type        = string
}