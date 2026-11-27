module "network" {
  source = "./modules/network"

  vpc_cidr          = var.vpc_cidr
  subnet_cidr       = var.subnet_cidr
  ssh_allowed_cidrs = var.ssh_allowed_cidrs
}

# Key pair generated locally, from the project root, with:
#   ssh-keygen -t rsa -b 4096 -m PEM -f ansible/cluster-key.pem -N ""
module "compute" {
  source = "./modules/compute"

  instance_count     = var.instance_count
  instance_type      = var.instance_type
  subnet_id          = module.network.subnet_id
  security_group_ids = [module.network.security_group_id, module.network.security_group_id2]
  public_key         = file("${path.root}/${var.public_key_path}")

  depends_on = [module.network]
}
