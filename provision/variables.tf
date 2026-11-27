variable "region" {
  description = "AWS region"
  type        = string
  default     = "us-east-1"
}

variable "vpc_cidr" {
  description = "CIDR block of the cluster VPC"
  type        = string
  default     = "10.0.0.0/28"
}

variable "subnet_cidr" {
  description = "CIDR block of the cluster subnet"
  type        = string
  default     = "10.0.0.0/28"
}

variable "ssh_allowed_cidrs" {
  description = "CIDR blocks allowed to SSH into the nodes"
  type        = list(string)
  default     = ["0.0.0.0/0"]
}

variable "instance_count" {
  description = "Number of EC2 instances in the cluster subnet (first is the control-plane, the rest are workers)"
  type        = number
  default     = 2
}

variable "instance_type" {
  description = "EC2 instance type (Kubernetes needs at least 2 vCPU / 2 GB RAM)"
  type        = string
  default     = "t3.medium"
}

variable "public_key_path" {
  description = "Path, relative to provision/, to the SSH public key generated with ssh-keygen (see README)"
  type        = string
  default     = "../ansible/cluster-key.pem.pub"

  validation {
    condition     = fileexists(var.public_key_path)
    error_message = "SSH public key not found. Generate the key pair first, from the project root: ssh-keygen -t rsa -b 4096 -m PEM -f ansible/cluster-key.pem -N \"\""
  }
}
