variable "aws_region" {
  description = "AWS region to deploy resources."
  type        = string
}

variable "environment" {
  description = "Environment name (e.g., dev, staging, prod)."
  type        = string
}

variable "tags" {
  description = "A map of tags to apply to all resources."
  type        = map(string)
  default     = {}
}

variable "stage" {
  description = "The stage name used by Atmos for state management."
  type        = string
}
