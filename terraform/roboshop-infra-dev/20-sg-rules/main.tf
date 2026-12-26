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