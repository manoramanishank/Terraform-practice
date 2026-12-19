
output "primary_db_endpoint" {
  description = "Primary RDS endpoint"
  value       = aws_db_instance.primary.endpoint
}

output "replica_db_endpoint" {
  description = "Read Replica endpoint"
  value       = aws_db_instance.replica.endpoint
}

output "primary_db_arn" {
  value = aws_db_instance.primary.arn
}
