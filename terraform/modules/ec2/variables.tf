variable "project_name" {
  type = string
}

variable "subnet_id" {
  type = string
}

variable "security_group_id" {
  type = string
}

variable "key_name" {
  type        = string
  description = "Existing EC2 key pair name in AWS"
}

variable "instance_type" {
  type    = string
  default = "t3.micro"
}
