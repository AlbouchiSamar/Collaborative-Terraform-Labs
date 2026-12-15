output "vpc_id" {
  description = "VPC ID consumed by the computing module"
  value       = aws_vpc.g1resource.id
}

output "subnet_id" {
  description = "Subnet ID consumed by the computing module"
  value       = aws_subnet.grp2.id
}
