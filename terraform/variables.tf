variable "aws_region" {
  type    = string
  default = "us-east-1"
}

variable "project_name" {
  type    = string
  default = "tc3"
}

# Lock SSH down to your public IP (/32)
variable "allowed_ssh_cidr" {
  type        = string
  description = "Your public IP in CIDR format, e.g. 1.2.3.4/32"
}

variable "key_name" {
  type        = string
  description = "Existing EC2 key pair name in AWS (do not include .pem)"
}
variable "challenge_bucket_name" {
  type        = string
  description = "Globally-unique S3 bucket name for tc3 (NOT the tfstate bucket)"
}
variable "ansible_private_key_path" {
  type        = string
  description = "Path to the SSH private key used by Ansible in WSL"
}
