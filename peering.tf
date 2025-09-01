# VPC Peering Connection
resource "aws_vpc_peering_connection" "peer" {
  vpc_id        = module.vpc_a.vpc_id
  peer_vpc_id   = module.vpc_b.vpc_id
  auto_accept   = true

  tags = {
    Name = "vpc-a-to-vpc-b"
  }
}

# Add route in VPC A to reach VPC B
resource "aws_route" "a-to-b" {
  route_table_id         = module.vpc_a.route_table_id
  destination_cidr_block = module.vpc_b.vpc_cidr
  vpc_peering_connection_id = aws_vpc_peering_connection.peer.id
}

# Add route in VPC B to reach VPC A
resource "aws_route" "b-to-a" {
  route_table_id         = module.vpc_b.route_table_id
  destination_cidr_block = module.vpc_a.vpc_cidr
  vpc_peering_connection_id = aws_vpc_peering_connection.peer.id
}
