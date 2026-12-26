data "aws_ssm_parameter" "sg_ids" {
  for_each = var.sg_names

  name = "/${var.project_name}/${var.environment}/${each.key}-sg-id"
}