output "subnet_ids" {
  value = [for s in aws_subnet.private : s.id]
}


output "vpc_id" {
  value = aws_vpc.tayo.id
}



output "private_subnet_ids" {
  value = aws_subnet.private[*].id
}



output "vpc_cidr" {
  value = aws_vpc.tayo.cidr_block
}


output "route_table_id" {
  value = aws_route_table.tayo.id
}
