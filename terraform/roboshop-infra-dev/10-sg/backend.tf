terraform {
  backend "s3" {
    key          = "roboshop/dev/10-sg/terraform.tfstate"
    region       = "us-east-1"
    encrypt      = true
    use_lockfile = true
  }
}