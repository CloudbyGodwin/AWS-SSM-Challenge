# Create VPC
resource "aws_vpc" "tayo" {
  cidr_block = var.cidr_block
  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = {
    Name = var.vpc_name
  }
}



# Get available AZs
data "aws_availability_zones" "available" {}

# Create two private subnets
resource "aws_subnet" "private" {
  count             = 2
  vpc_id            = aws_vpc.tayo.id
  cidr_block        = cidrsubnet(var.cidr_block, 4, count.index)
  availability_zone = data.aws_availability_zones.available.names[count.index]

  tags = {
    Name = "${var.vpc_name}-private-subnet-${count.index + 1}"
  }
}

# Create Route Table
resource "aws_route_table" "tayo" {
  vpc_id = aws_vpc.tayo.id

  tags = {
    Name = "${var.vpc_name}-rt"
  }
}

# Associate Route Table with all subnets
resource "aws_route_table_association" "private" {
  count          = length(aws_subnet.private[*].id)
  subnet_id      = aws_subnet.private[count.index].id
  route_table_id = aws_route_table.tayo.id
}



