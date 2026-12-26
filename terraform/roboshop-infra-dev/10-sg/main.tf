resource "aws_security_group" "roboshop_sg" {
  for_each = var.sg_names

  name        = "${var.project_name}-${var.environment}-${each.key}-sg"
  description = "Security group for ${each.key}"
  vpc_id      = data.aws_ssm_parameter.vpc_id.value

  tags = {
    Name        = "${var.project_name}-${var.environment}-${each.key}-sg"
    Project     = var.project_name
    Environment = var.environment
  }
}