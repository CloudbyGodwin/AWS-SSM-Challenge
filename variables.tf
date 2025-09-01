variable "aws_region" {
  description = "AWS region to deploy into"
  type        = string
  default     = "us-east-1"
}

variable "vpc1_cidr" {
  description = "CIDR block for first VPC"
  type        = string
}

variable "vpc2_cidr" {
  description = "CIDR block for second VPC"
  type        = string
}

variable "project_prefix" {
  description = "Prefix for naming AWS resources"
  type        = string
  default     = "ssm-chal"
}


variable "db_username" {
  description = "Master DB username"
  type        = string
  default     = "admin"
}

variable "db_password" {
  description = "Master DB password"
  type        = string
  sensitive   = true
}


variable "instance_type" {
  description = "Instance type for EC2 instances"
  type        = string
  default     = "t3.micro"
}
