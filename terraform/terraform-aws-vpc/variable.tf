variable "project_name" {
   type = string
}

variable "environment" {
   type = string
}

variable "vpc_cidr" {
  description = "IPv4 CIDR block for the VPC"
  type        = string
  default     = "10.0.0.0/16"
}

variable "public_subnets" {
  description = "Map of public subnets keyed by logical name"
  type = map(object({
    cidr_block        = string
    availability_zone = string
  }))

  default = {
    public-a = {
      cidr_block        = "10.0.1.0/24"
      availability_zone = "us-east-1a"
    }
  }
    public-b = {
      cidr_block        = "10.0.2.0/24"
      availability_zone = "us-east-1b"
    }
  }


variable "private_subnets" {
  description = "Map of public subnets keyed by logical name"
  type = map(object({
    cidr_block        = string
    availability_zone = string
  }))
  default = {
    private-a = {
      cidr_block        = "10.0.11.0/24"
      availability_zone = "us-east-1a"
    }
    private-b = {
      cidr_block        = "10.0.12.0/24"
      availability_zone = "us-east-1b"
    }
  }
}

variable "database_subnets" {
  description = "Map of public subnets keyed by logical name"
  type = map(object({
    cidr_block        = string
    availability_zone = string
  }))
  default = {
    database-a = {
      cidr_block        = "10.0.21.0/24"
      availability_zone = "us-east-1a"
    }
    database-b = {
      cidr_block        = "10.0.22.0/24"
      availability_zone = "us-east-1b"
    }
  }
}

