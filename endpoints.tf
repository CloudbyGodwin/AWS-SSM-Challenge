

locals {
  ssm_interface_services = toset([
    "ssm",
    "ssmmessages",
    "ec2messages",
  ])
}

# VPC A 
resource "aws_security_group" "vpce_a" {
  name        = "${var.project_prefix}-vpce-a-sg"
  description = "Allow HTTPS to VPC Interface Endpoints in VPC A"
  vpc_id      = module.vpc_a.vpc_id

  ingress {
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = [module.vpc_a.vpc_cidr != null ? module.vpc_a.vpc_cidr : "0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = { Name = "${var.project_prefix}-vpce-a-sg" }
}

resource "aws_vpc_endpoint" "a_endpoints" {
  for_each           = local.ssm_interface_services
  vpc_id             = module.vpc_a.vpc_id
  service_name       = "com.amazonaws.${var.aws_region}.${each.key}"
  vpc_endpoint_type  = "Interface"
  subnet_ids         = module.vpc_a.subnet_ids
  security_group_ids = [aws_security_group.vpce_a.id]
  private_dns_enabled = true

  tags = { Name = "${var.project_prefix}-vpce-a-${each.key}" }
}

# VPC B 
resource "aws_security_group" "vpce_b" {
  name        = "${var.project_prefix}-vpce-b-sg"
  description = "Allow HTTPS to VPC Interface Endpoints in VPC B"
  vpc_id      = module.vpc_b.vpc_id

  ingress {
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = [module.vpc_b.vpc_cidr != null ? module.vpc_b.vpc_cidr : "0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = { Name = "${var.project_prefix}-vpce-b-sg" }
}

resource "aws_vpc_endpoint" "b_endpoints" {
  for_each           = local.ssm_interface_services
  vpc_id             = module.vpc_b.vpc_id   
  service_name       = "com.amazonaws.${var.aws_region}.${each.key}"
  vpc_endpoint_type  = "Interface"
  subnet_ids         = module.vpc_b.subnet_ids
  security_group_ids = [aws_security_group.vpce_b.id]
  private_dns_enabled = true

  tags = { Name = "${var.project_prefix}-vpce-b-${each.key}" }
}
