# recent Amazon Linux 2 AMI 
data "aws_ami" "al2" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["amzn2-ami-hvm-*-x86_64-gp2"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}

# Security Groups
resource "aws_security_group" "ec2_a_sg" {
  name        = "${var.project_prefix}-ec2-a-sg"
  description = "EC2 SG for VPC A (no ingress, allow all egress)"
  vpc_id      = module.vpc_a.vpc_id

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"] 
  }

  tags = { Name = "${var.project_prefix}-ec2-a-sg" }
}

# VPC B EC2 SG (no inbound admin ports; allow egress)
resource "aws_security_group" "ec2_b_sg" {
  name        = "${var.project_prefix}-ec2-b-sg"
  description = "EC2 SG for VPC B (no ingress, allow all egress)"
  vpc_id      = module.vpc_b.vpc_id

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"] 
  }

  tags = { Name = "${var.project_prefix}-ec2-b-sg" }
}


# Instance in VPC A
module "ec2_a" {
  source = "./modules/ec2"

  name                 = "${var.project_prefix}-ec2-a"
  ami_id               = data.aws_ami.al2.id
  instance_type        = var.instance_type
  subnet_id            = module.vpc_a.private_subnet_ids[0]
  security_group_ids   = [aws_security_group.ec2_a_sg.id]
  iam_instance_profile = aws_iam_instance_profile.ssm_profile.name
  associate_public_ip  = false
  user_data            = "" 
}

# Instance in VPC B
module "ec2_b" {
  source = "./modules/ec2"

  name                 = "${var.project_prefix}-ec2-b"
  ami_id               = data.aws_ami.al2.id
  instance_type        = var.instance_type
  subnet_id            = module.vpc_b.private_subnet_ids[0]
  security_group_ids   = [aws_security_group.ec2_b_sg.id]
  iam_instance_profile = aws_iam_instance_profile.ssm_profile.name
  associate_public_ip  = false
  user_data            = ""
}
