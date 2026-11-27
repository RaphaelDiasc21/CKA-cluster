output "instance_public_ips" {
  value = module.compute.public_ips
}

output "instance_private_ips" {
  value = module.compute.private_ips
}

output "ssh_commands" {
  value = [for ip in module.compute.public_ips : "ssh -i ../ansible/cluster-key.pem ubuntu@${ip}"]
}
