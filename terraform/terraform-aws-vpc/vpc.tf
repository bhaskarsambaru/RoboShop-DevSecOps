resource "aws_vpc" "main" {
  cidr_block           = var.vpc_cidr
  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = {
    Name = local.resource_name
  }
}

resource "aws_internet_gateway" "igw" {
  vpc_id = aws_vpc.main.id

  tags = {
    Name = ${local.resource_name}-igw
   }
}

resouce "aws_subnet" "public_subnet" {
  for_each = var.public_subnet
  vpc_id = var.aws_vpc.main.id
  cidr_block = var.public_subnet.cidr_block.id
  availablility_zone = slice(data.aws_availability_zones.available.values, 0, 2)
}