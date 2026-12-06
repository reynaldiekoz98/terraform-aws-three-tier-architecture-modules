variable "name" {
  description = "Name prefix."
  type        = string
}

variable "subnet_ids" {
  description = "Private app subnets for the ASG."
  type        = list(string)
}

variable "security_group_id" {
  description = "App tier security group ID."
  type        = string
}

variable "target_group_arn" {
  description = "ALB target group to register instances with."
  type        = string
}

variable "instance_type" {
  description = "EC2 instance type."
  type        = string
  default     = "t3.micro"
}

variable "min_size" {
  description = "ASG minimum size."
  type        = number
  default     = 2
}

variable "max_size" {
  description = "ASG maximum size."
  type        = number
  default     = 4
}

variable "desired_capacity" {
  description = "ASG desired capacity."
  type        = number
  default     = 2
}

variable "user_data" {
  description = "Plain-text user data script (encoded by the module)."
  type        = string
  default     = <<-EOT
    #!/bin/bash
    dnf install -y nginx
    echo "hello from $(hostname)" > /usr/share/nginx/html/index.html
    systemctl enable --now nginx
  EOT
}

variable "tags" {
  description = "Tags applied to all resources."
  type        = map(string)
  default     = {}
}
