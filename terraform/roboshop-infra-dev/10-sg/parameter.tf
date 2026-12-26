resource "aws_ssm_parameter" "sg_ids" {
  for_each = aws_security_group.roboshop_sg

  name  = "/${var.project_name}/${var.environment}/${each.key}-sg-id"
  type  = "String"
  value = each.value.id
}