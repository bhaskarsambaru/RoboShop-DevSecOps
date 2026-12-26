# variable "instance_type" {
#     type = string
#     default = "t3.micro"
# }

# variable "region" {
#     type = string
#     default = "us-east-1"
# }
# variable "project_name" {
#     type = string
#     default = "roboshop"
# }

# Object: Named attributes, each with its own defined type
variable "config" {
  type = object({
    region            = string
    project_name      = string
    my_ip = string
  })
}

variable "instance" {
    type = map(object({
  instance_type = string
  port          = number
  source        = list(string)
}))