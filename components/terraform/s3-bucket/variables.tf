variable "aws_region" {
  description = "AWS region to deploy resources."
  type        = string
}

variable "environment" {
  description = "Environment name (e.g., dev, staging, prod)."
  type        = string
}

variable "stage" {
  description = "The stage name used by Atmos for state management."
  type        = string
}

variable "tags" {
  description = "A map of tags to apply to all resources."
  type        = map(string)
  default     = {}
}

variable "bucket_name" {
  description = "Name of the S3 bucket."
  type        = string
}

variable "force_destroy" {
  description = "Allow destruction of non-empty bucket."
  type        = bool
  default     = false
}

variable "lifecycle_rules" {
  description = "List of lifecycle rules for the S3 bucket."
  type = list(object({
    id      = string
    enabled = bool
    prefix  = optional(string, "")
    expiration_days = optional(number, null)
    transition = optional(list(object({
      days          = number
      storage_class = string
    })), [])
  }))
  default = []
}

variable "acl" {
  description = "Canned ACL to apply to the bucket."
  type        = string
  default     = "private"
}

variable "policy" {
  description = "JSON bucket policy to attach. If null, no policy is attached."
  type        = string
  default     = null
}
