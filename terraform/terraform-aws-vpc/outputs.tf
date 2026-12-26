output "vpc_id" {
  description = "VPC ID roboshop project"
  value       = aws_vpc.main.id
}

output "public_subnet_ids" {
  value = values(aws_subnet.public_subnet)[*].id
}

output "private_subnet_ids" {
  value = values(aws_subnet.private_subnet)[*].id
}

output "database_subnet_ids" {
  value = values(aws_subnet.database_subnet)[*].id
}