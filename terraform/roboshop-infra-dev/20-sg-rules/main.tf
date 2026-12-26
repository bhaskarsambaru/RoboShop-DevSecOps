# resource "aws_vpc_security_group_ingress_rule" "catalogue to mongodb" {
#   security_group_id = aws_ssm_parameter.sg_ids.id
#   description       = "Allow Catalogue to Mongodb 27017"
#   cidr_ipv4         = aws_vpc.main.cidr_block
#   from_port         = 27017
#   to_port           = 27017
#   ip_protocol       = "tcp"
# }

resource "aws_vpc_security_group_ingress_rule" "allow" {
  for_each = var.sg_rules

  security_group_id            = data.aws_ssm_parameter.sg_ids[each.value.destination].value
  referenced_security_group_id = data.aws_ssm_parameter.sg_ids[each.value.source].value

  from_port   = each.value.port
  to_port     = each.value.port
  ip_protocol = "tcp"
}

resource "aws_vpc_security_group_ingress_rule" "laptop_to_bastion" {
  security_group_id = data.aws_ssm_parameter.sg_ids["bastion"].value
  cidr_ipv4         = var.admin_cidr
  from_port         = 22
  to_port           = 22
  ip_protocol       = "tcp"
}

resource "aws_vpc_security_group_ingress_rule" "bastion_to_servers" {
  for_each = setsubtract(var.sg_names, toset([
    "bastion",
    "frontend-alb",
    "backend-alb"
  ]))

  security_group_id            = data.aws_ssm_parameter.sg_ids[each.key].value
  referenced_security_group_id = data.aws_ssm_parameter.sg_ids["bastion"].value

  from_port   = 22
  to_port     = 22
  ip_protocol = "tcp"
}

resource "aws_vpc_security_group_ingress_rule" "public_frontend" {
  security_group_id = data.aws_ssm_parameter.sg_ids["frontend-alb"].value
  cidr_ipv4         = "0.0.0.0/0"
  from_port         = 80
  to_port           = 80
  ip_protocol       = "tcp"
}

resource "aws_vpc_security_group_egress_rule" "allow_outbound" {
  for_each = var.sg_names

  security_group_id = data.aws_ssm_parameter.sg_ids[each.key].value
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1"
}