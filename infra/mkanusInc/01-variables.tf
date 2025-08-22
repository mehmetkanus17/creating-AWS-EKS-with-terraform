
variable "aws_region" {
  description = "AWS region"
}

variable "vpc_name" {
  description = "Name of the vpc"
}

variable "cluster_name" {
  description = "Name of the EKS cluster"
}

variable "desired_size" {
  type        = string
  description = "The size of the node VMs"
}

variable "min_size" {
  type        = number
  description = "Minimum number of nodes in the node pool"
}

variable "max_size" {
  type        = number
  description = "Maximum number of nodes in the node pool"
}