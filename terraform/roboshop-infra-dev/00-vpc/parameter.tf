resource "aws_ssm_parameter" "vpc_id" {
  name        = "/${var.project_name}/${var.environment}/vpc-id"
  description = "Deployment environment"
  type        = "String"
  value       = module.vpc.vpc_id

  tags = {
    environment = "${var.environment}"
  }
}

resource "aws_ssm_parameter" "public_subnet_ids" {
  name        = "/${var.project_name}/${var.environment}/public_subnet_ids"
  description = "Comma-separated list of public subnet IDs"
  type        = "StringList"
  value       = join(",", module.vpc.public_subnet_ids)
}

resource "aws_ssm_parameter" "private_subnet_ids" {
  name        = "/${var.project_name}/${var.environment}/private_subnet_ids"
  description = "Comma-separated list of private subnet IDs"
  type        = "StringList"
  value       = join(",", module.vpc.private_subnet_ids)
}

resource "aws_ssm_parameter" "database_subnet_ids" {
  name        = "/${var.project_name}/${var.environment}/database_subnet_ids"
  description = "Comma-separated list of database subnet IDs"
  type        = "StringList"
  value       = join(",", module.vpc.database_subnet_ids)
}