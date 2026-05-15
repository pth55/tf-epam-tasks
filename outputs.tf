output "vpc_id" {
  description = "The ID of the VPC"
  value       = aws_vpc.main.id
}

output "vpc_cidr" {
  description = "The CIDR block of the VPC"
  value       = aws_vpc.main.cidr_block
}

output "subnet_public_a_id" {
  description = "The ID of public subnet in eu-west-1a"
  value       = aws_subnet.public_a.id
}

output "subnet_public_b_id" {
  description = "The ID of public subnet in eu-west-1b"
  value       = aws_subnet.public_b.id
}

output "subnet_public_c_id" {
  description = "The ID of public subnet in eu-west-1c"
  value       = aws_subnet.public_c.id
}

output "internet_gateway_id" {
  description = "The ID of the Internet Gateway"
  value       = aws_internet_gateway.main.id
}

output "route_table_id" {
  description = "The ID of the public route table"
  value       = aws_route_table.public.id
}
