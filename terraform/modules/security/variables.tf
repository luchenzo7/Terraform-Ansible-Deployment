variable "project_name" {
  type = string
}

variable "vpc_id" {
  type = string
}

variable "allowed_ssh_cidr" {
  type        = string
  description = "Your public IP in CIDR format, e.g. 1.2.3.4/32"
}
