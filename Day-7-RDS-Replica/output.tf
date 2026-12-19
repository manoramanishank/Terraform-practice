
output "db_endpoint" {
  description = "Private MySQL endpoint for the Day 7 RDS instance."
  value       = aws_db_instance.day_7.address
}

output "replica_endpoint" {
  description = "Private MySQL endpoint for the Day 7 read replica."
  value       = aws_db_instance.day_7_replica.address
}

output "replica_arn" {
  description = "ARN of the Day 7 read replica."
  value       = aws_db_instance.day_7_replica.arn
}

