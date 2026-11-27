# Ansible inventory built from the EC2 instances: node 0 is the control-plane,
# every other node is a worker
resource "local_file" "ansible_inventory" {
  filename        = "${path.root}/../ansible/inventory.ini"
  file_permission = "0644"

  content = templatefile("${path.root}/../ansible/inventory.tftpl", {
    control_plane = {
      public_ip  = module.compute.public_ips[0]
      private_ip = module.compute.private_ips[0]
    }
    workers = [
      for i in range(1, length(module.compute.public_ips)) : {
        public_ip  = module.compute.public_ips[i]
        private_ip = module.compute.private_ips[i]
      }
    ]
  })
}
