resource "aws_security_group" "roboshop_sg" {
  for_each    = var.instance
  name        = "${var.config.project_name}-${each.key}-sg"
  description = "security group for ${each.key}"
  vpc_id      = data.aws_vpc.default.id

  tags = {
    name    = each.key
    project = var.config.project_name
  }
}

resource "aws_vpc_security_group_egress_rule" "allow_all_outbound" {
  for_each          = aws_security_group.roboshop_sg
  security_group_id = each.value.id
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1"
}
resource "aws_vpc_security_group_ingress_rule" "laptop_to_ansible" {
  security_group_id = aws_security_group.roboshop_sg["ansible"].id
  cidr_ipv4         = var.config.my_ip
  from_port         = 22
  to_port           = 22
  ip_protocol       = "tcp"
}

