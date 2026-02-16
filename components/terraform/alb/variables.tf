variable "aws_region" {
  description = "AWS region to deploy resources."
  type        = string
}

variable "environment" {
  description = "Environment name"
  type        = string
}

variable "stage" {
  description = "The stage name used by Atmos"
  type        = string
}

variable "tags" {
  description = "A map of tags to apply to all resources."
  type        = map(string)
  default     = {}
}

variable "alb_name" {
  description = "Name of the Application Load Balancer."
  type        = string
}

variable "internal" {
  description = "Whether the ALB is internal."
  type        = bool
  default     = false
}

variable "vpc_id" {
  description = "VPC ID where the ALB will be deployed."
  type        = string
}

variable "subnet_ids" {
  description = "List of subnet IDs for the ALB."
  type        = list(string)
}

variable "security_group_ids" {
  description = "List of security group IDs for the ALB."
  type        = list(string)
  default     = []
}

variable "access_logs_s3_bucket_component_name" {
  description = "The Atmos component name of the S3 bucket used for ALB access logs."
  type        = string
  default     = "s3-bucket"
}

variable "access_logs_enabled" {
  description = "Enable ALB access logs to S3."
  type        = bool
  default     = true
}

variable "access_logs_prefix" {
  description = "S3 key prefix for ALB access logs."
  type        = string
  default     = "alb-logs"
}
