output "vpc_id" {
  description = "The VPC ID"
  value       = aws_vpc.vpc.id
}

output "vpc_cidr_block" {
  description = "The VPC CIDR Block"
  value       = aws_vpc.vpc.cidr_block
}

output "public_subnet_ids" {
  description = "The public subnet IDs"
  value       = [for subnet in aws_subnet.public : subnet.id]
}

output "private_subnet_ids" {
  description = "The private subnet IDs"
  value       = [for subnet in aws_subnet.private : subnet.id]
}

output "nat_gateway_ids" {
  description = "The NAT gateway IDs"
  value       = [for nat in aws_nat_gateway.nat : nat.id]
}

output "internet_gateway_id" {
  description = "The Internet Gateway ID"
  value       = aws_internet_gateway.igw.id
}

output "public_route_table_ids" {
  description = "List of Public Route Table IDs"
  value       = [aws_route_table.public.id]
}

output "private_route_table_ids" {
  description = "List of Private Route Table IDs"
  value       = [aws_route_table.private.id]
}