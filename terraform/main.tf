# ######################################### MongoDB instance ############################################
# resource "aws_instance" "mongodb" {
#   ami                    = "ami-0055977a6e828a4f4"
#   instance_type          =  var.instance_type
#   vpc_security_group_ids = [aws_security_group.mongodb.id]

# tags = {
#   Name = "roboshop-MongoDB"
# }

# }

# ######################################### Ansible instance ############################################
# resource "aws_instance" "Ansible" {
#   ami                    = "ami-0055977a6e828a4f4"
#   instance_type          = "t3.micro"
#   vpc_security_group_ids = [aws_security_group.ansible.id]

# tags = {
#   Name = "roboshop-ansible"
# }

# }

# ######################################### Catalogue instance ############################################
# resource "aws_instance" "catalogue" {
#   ami                    = "ami-0055977a6e828a4f4"
#   instance_type          = "t3.micro"
#   vpc_security_group_ids = [aws_security_group.catalogue.id]

# tags = {
#   Name = "roboshop-catalogue"
# }

# }

# #############################################################################################################
# #############################################################################################################

resource "aws_instance" "roboshop_servers" {
  for_each      = toset(var.instance_name)
  ami           = data.aws_ami.ami_id.id
  instance_type = var.config.instance_type

  tags = {
    Name = each.key
  }
}
