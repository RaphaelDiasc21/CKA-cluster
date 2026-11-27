output "vpc_id" {
  value = aws_vpc.cluster_vpc.id
}

output "subnet_id" {
  value = aws_subnet.cluster_subnet.id
}

output "security_group_id" {
  value = aws_security_group.cluster_sg.id
}


output "security_group_id2" {
  value = aws_security_group.cluster_sg2.id
}
