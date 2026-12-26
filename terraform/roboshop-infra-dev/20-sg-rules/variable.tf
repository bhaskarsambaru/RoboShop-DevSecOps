variable "project_name" {
  type = string
}

variable "environment" {
  type = string
}

variable "region" {
  type = string
}


variable "sg_names" {
  type = set(string)
}

variable "sg_rules" {
  type = map(object({
    source      = string
    destination = string
    port        = number
  }))
}

variable "admin_cidr" {
  type = string
}

variable "BUCKET" {
  type = string
}