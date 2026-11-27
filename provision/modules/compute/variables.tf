variable "instance_count" {
  description = "Number of EC2 instances"
  type        = number
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
}

variable "subnet_id" {
  description = "Subnet where the instances are launched"
  type        = string
}

variable "security_group_ids" {
  description = "Security groups attached to the instances"
  type        = list(string)
}

variable "key_name" {
  description = "Name of the AWS key pair"
  type        = string
  default     = "cluster-key"
}

variable "public_key" {
  description = "SSH public key material"
  type        = string
}

variable "root_volume_size" {
  description = "Root volume size in GB"
  type        = number
  default     = 20
}

variable "control_plane_user_data" {
  description = "User data script for the control-plane node (first instance)"
  type        = string
  default     = null
}
