

# IAM Role EC2 will assume
resource "aws_iam_role" "ssm_role" {
  name = "${var.project_prefix}-ec2-ssm-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Sid    = "EC2AssumeRole"
      Effect = "Allow"
      Principal = { Service = "ec2.amazonaws.com" }
      Action    = "sts:AssumeRole"
    }]
  })
}

#  permissions for SSM Agent
resource "aws_iam_role_policy_attachment" "ssm_core" {
  role       = aws_iam_role.ssm_role.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonSSMManagedInstanceCore"
}

# EC2 attaches a Role via an Instance Profile
resource "aws_iam_instance_profile" "ssm_profile" {
  name = "${var.project_prefix}-ec2-ssm-profile"
  role = aws_iam_role.ssm_role.name
}
