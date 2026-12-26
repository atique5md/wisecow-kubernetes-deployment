variable "aws_region" {
  default = "ap-south-1"
}

variable "instance_type" {
  default = "t3.medium"
}

variable "key_name" {
  type        = string
  description = "Existing AWS EC2 key pair name"
}

variable "my_ip" {
  type        = string
  description = "Your public IP in CIDR format"
}

variable "worker_count" {
  default = 2
}