output "asg_name" {
  description = "Auto Scaling Group name."
  value       = aws_autoscaling_group.this.name
}

output "iam_role_name" {
  description = "Instance IAM role name (attach extra policies here)."
  value       = aws_iam_role.this.name
}
