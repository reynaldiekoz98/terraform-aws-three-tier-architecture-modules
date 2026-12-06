variable "name" {
  description = "Name prefix."
  type        = string
}

variable "vpc_id" {
  description = "VPC to create the security groups in."
  type        = string
}

variable "alb_ingress_cidrs" {
  description = "CIDRs allowed to reach the ALB."
  type        = list(string)
  default     = ["0.0.0.0/0"]
}

variable "app_port" {
  description = "Port the application listens on."
  type        = number
  default     = 80
}

variable "db_port" {
  description = "Port the database listens on."
  type        = number
  default     = 3306
}

variable "tags" {
  description = "Tags applied to all resources."
  type        = map(string)
  default     = {}
}
