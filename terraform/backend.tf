terraform {
  backend "s3" {
    bucket         = "lucas-tfstate-us-east-1"
    key            = "tc3/terraform.tfstate"
    region         = "us-east-1"
    dynamodb_table = "terraform-locks"
    encrypt        = true
  }
}
