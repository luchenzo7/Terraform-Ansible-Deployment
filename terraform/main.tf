module "networking" {
  source       = "./modules/networking"
  project_name = var.project_name

  # Optional: change later if you want
  vpc_cidr           = "10.0.0.0/16"
  public_subnet_cidr = "10.0.1.0/24"
  az                 = "us-east-1a"
}
module "security" {
  source           = "./modules/security"
  project_name     = var.project_name
  vpc_id           = module.networking.vpc_id
  allowed_ssh_cidr = var.allowed_ssh_cidr
}
module "ec2" {
  source            = "./modules/ec2"
  project_name      = var.project_name
  subnet_id         = module.networking.public_subnet_id
  security_group_id = module.security.security_group_id
  key_name          = var.key_name

  # Optional:
  instance_type = "t3.micro"
}
module "s3" {
  source       = "./modules/s3"
  project_name = var.project_name
  bucket_name  = var.challenge_bucket_name
}
