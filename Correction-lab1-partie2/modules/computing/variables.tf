variable "vpc_id" {
  description = "VPC ID received from the networking module"
  type        = string
}

variable "subnet_id" {
  description = "Subnet ID received from the networking module"
  type        = string
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
}

variable "instance_count" {
  description = "Number of EC2 instances to create"
  type        = number
}
