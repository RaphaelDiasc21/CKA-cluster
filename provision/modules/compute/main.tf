resource "aws_key_pair" "cluster_key" {
  key_name   = var.key_name
  public_key = var.public_key
}

# Latest Ubuntu 24.04 LTS (Canonical)
data "aws_ami" "ubuntu" {
  most_recent = true
  owners      = ["099720109477"]

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd-gp3/ubuntu-noble-24.04-amd64-server-*"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}

resource "aws_instance" "cluster_node" {
  count = var.instance_count

  ami                    = data.aws_ami.ubuntu.id
  instance_type          = var.instance_type
  subnet_id              = var.subnet_id
  vpc_security_group_ids = var.security_group_ids
  key_name               = aws_key_pair.cluster_key.key_name
  availability_zone      = "us-east-1a"

  # The first node is the control-plane; only it receives the bootstrap script
  # user_data                   = count.index == 0 ? var.control_plane_user_data : null
  # user_data_replace_on_change = true

  root_block_device {
    volume_size = var.root_volume_size
    volume_type = "gp3"
  }

  tags = {
    Name = count.index == 0 ? "control-plane" : "worker-${count.index}"
  }

  # The AMI is resolved when the cluster is created; a newer Ubuntu AMI on a later
  # apply must not recreate the nodes (and break the cluster)
  lifecycle {
    ignore_changes = [ami]
  }
}
