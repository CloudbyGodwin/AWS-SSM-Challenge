output "vpc_a" {
  value = module.vpc_a.vpc_id
}

output "vpc_b" {
  value = module.vpc_b.vpc_id
}


output "iam_role_name" {
  value = aws_iam_role.ssm_role.name
}

output "instance_profile_name" {
  value = aws_iam_instance_profile.ssm_profile.name
}


output "rds_endpoint_a" {
  description = "RDS endpoint in VPC A"
  value       = aws_db_instance.rds_a.endpoint
}


# EC2 Outputs
output "ec2_a_private_ip" {
  value = module.ec2_a.private_ip
}

output "ec2_b_private_ip" {
  value = module.ec2_b.private_ip
}

output "ec2_a_instance_id" {
  value = module.ec2_a.instance_id
}

output "ec2_b_instance_id" {
  value = module.ec2_b.instance_id
}

