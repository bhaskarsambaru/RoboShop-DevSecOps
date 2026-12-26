terraform {
  backend "s3" {
    key          = "roboshop/dev/00-vpc/terraform.tfstate"
    region       = "us-east-1"
    encrypt      = true
    use_lockfile = true
  }
}