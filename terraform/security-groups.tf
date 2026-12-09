# 1. Create the Security Group
resource "aws_security_group" "mongodb" {
  name        = "roboshop-mongodb-sg"
  description = "Allow HTTP, HTTPS, and SSH inbound traffic"
  vpc_id      = "vpc-0e41a79a037dcdf72" # Omit to use the default VPC

  tags = {
    Name = "roboshop-mongodb-sg"
  }
}

# 3. Outbound Rule (Egress)
resource "aws_vpc_security_group_egress_rule" "allow_all_outbound" {
  security_group_id = aws_security_group.mongodb.id
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1" # "-1" means all protocols and ports
  description       = "Allow all outbound traffic"
}

resource "aws_vpc_security_group_ingress_rule" "allow_catalogue_to_mongodb" {
  security_group_id            = aws_security_group.mongodb.id # Target SG receiving the rule
  referenced_security_group_id = aws_security_group.catalogue.id # Source SG allowed to send traffic
  from_port                    = 27017
  to_port                      = 27017
  ip_protocol                  = "tcp"
}

############################ Create the Security Group for ansible ######################################
resource "aws_security_group" "ansible" {
  name        = "roboshop-ansible-sg"
  description = "Allow HTTP, HTTPS, and SSH inbound traffic"
  vpc_id      = "vpc-0e41a79a037dcdf72" # Omit to use the default VPC

  tags = {
    Name = "roboshop-ansible-sg"
  }
}

resource "aws_vpc_security_group_ingress_rule" "allow_all" {
  security_group_id = aws_security_group.ansible.id
  cidr_ipv4         = "49.43.226.178/32" # Restrict to your IP range
  from_port         = 22
  ip_protocol       = "TCP"
  to_port           = 22
  description       = "Allow SSH from office network"

}

  # 3. Outbound Rule (Egress)
resource "aws_vpc_security_group_egress_rule" "allow_all" {
  security_group_id = aws_security_group.ansible.id
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1" # "-1" means all protocols and ports
  description       = "Allow all outbound traffic"
}

resource "aws_vpc_security_group_ingress_rule" "allow_mongodb_to_ansible" {
  security_group_id            = aws_security_group.mongodb.id # Target SG receiving the rule
  referenced_security_group_id = aws_security_group.ansible.id # Source SG allowed to send traffic
  from_port                    = 22
  to_port                      = 22
  ip_protocol                  = "tcp"
}

############################ Create the Security Group for catalogue ######################################
resource "aws_security_group" "catalogue" {
  name        = "roboshop-catalogue-sg"
  description = "Allow HTTP, HTTPS, and SSH inbound traffic"
  vpc_id      = "vpc-0e41a79a037dcdf72" # Omit to use the default VPC

  tags = {
    Name = "roboshop-catalogue-sg"
  }
}

resource "aws_vpc_security_group_ingress_rule" "allow_all_a" {
  security_group_id = aws_security_group.catalogue.id
  cidr_ipv4         = "49.43.226.178/32" # Restrict to your IP range
  from_port         = 22
  ip_protocol       = "TCP"
  to_port           = 22
  description       = "Allow SSH from office network"

}

  # 3. Outbound Rule (Egress)
resource "aws_vpc_security_group_egress_rule" "allow_all_a" {
  security_group_id = aws_security_group.catalogue.id
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1" # "-1" means all protocols and ports
  description       = "Allow all outbound traffic"
}

resource "aws_vpc_security_group_ingress_rule" "allow_ansible_to_catalogue" {
  security_group_id            = aws_security_group.catalogue.id # Target SG receiving the rule
  referenced_security_group_id = aws_security_group.ansible.id # Source SG allowed to send traffic
  from_port                    = 22
  to_port                      = 22
  ip_protocol                  = "tcp"
}

