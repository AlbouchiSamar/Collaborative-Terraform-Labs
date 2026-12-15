output "vpc_id" {
  value = aws_vpc.g1resource.id
}

output "subnet_id" {
  value = aws_subnet.grp2.id
}
