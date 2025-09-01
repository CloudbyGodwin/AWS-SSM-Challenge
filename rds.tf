# RDS Subnet Group
resource "aws_db_subnet_group" "rds_subnet_group_a" {
  name       = "${var.project_prefix}-rds-subnet-group-a"
 subnet_ids  = module.vpc_a.private_subnet_ids 

  tags = {
    Name = "${var.project_prefix}-rds-subnet-group-a"
  }

   lifecycle {
    create_before_destroy = false
  }
}

# RDS Security Group

resource "aws_security_group" "rds_sg_a" {
  name   = "${var.project_prefix}-rds-sg-a"
  vpc_id = module.vpc_a.vpc_id

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "${var.project_prefix}-rds-sg-a"
  }
}




resource "aws_security_group_rule" "rds_ingress_vpc_a" {
  type              = "ingress"
  from_port         = 3306
  to_port           = 3306
  protocol          = "tcp"
  cidr_blocks       = [module.vpc_a.vpc_cidr]
  security_group_id = aws_security_group.rds_sg_a.id
}

resource "aws_security_group_rule" "rds_ingress_vpc_b" {
  type              = "ingress"
  from_port         = 3306
  to_port           = 3306
  protocol          = "tcp"
  cidr_blocks       = [module.vpc_b.vpc_cidr]
  security_group_id = aws_security_group.rds_sg_a.id
}




# RDS Instance
resource "aws_db_instance" "rds_a" {
  identifier             = "${var.project_prefix}-rds-a"
  allocated_storage      = 20
  engine                 = "mysql"
  engine_version         = "8.0.42"
  instance_class         = "db.t3.micro"
  username               = var.db_username
  password               = var.db_password 
  db_subnet_group_name   = aws_db_subnet_group.rds_subnet_group_a.name
  vpc_security_group_ids = [aws_security_group.rds_sg_a.id]
  skip_final_snapshot    = true
  publicly_accessible    = false

  tags = {
    Name = "${var.project_prefix}-rds-a"
  }
}
