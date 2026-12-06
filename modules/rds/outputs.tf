output "endpoint" {
  description = "DB connection endpoint (host:port)."
  value       = aws_db_instance.this.endpoint
}

output "master_secret_arn" {
  description = "Secrets Manager ARN holding the master password."
  value       = aws_db_instance.this.master_user_secret[0].secret_arn
}
