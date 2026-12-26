terraform {
  backend "s3" {
    key          = "roboshop/dev/20-sg-rules/terraform.tfstate"
    region       = "us-east-1"
    encrypt      = true
    use_lockfile = true
  }
}