
output "role_arn" {
  description = "The IAM Role ARN Prisma will assume"
  value       = aws_iam_role.prisma_role.arn
}

output "account_id" {
  description = "AWS account ID"
  value       = var.aws_account_id
}
