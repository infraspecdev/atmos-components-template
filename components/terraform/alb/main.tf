# ---------------------------------------------------------------------------
# Read the S3 bucket ID from remote state (deployed separately)
# ---------------------------------------------------------------------------
locals {
  access_logs_bucket_id = data.terraform_remote_state.s3_bucket.outputs.bucket_id
}

# ---------------------------------------------------------------------------
# Application Load Balancer
# ---------------------------------------------------------------------------
resource "aws_lb" "this" {
  name               = var.alb_name
  internal           = var.internal
  load_balancer_type = "application"
  security_groups    = var.security_group_ids
  subnets            = var.subnet_ids

  dynamic "access_logs" {
    for_each = var.access_logs_enabled ? [1] : []
    content {
      bucket  = local.access_logs_bucket_id
      prefix  = var.access_logs_prefix
      enabled = true
    }
  }

  tags = merge(var.tags, {
    Environment = var.environment
    Component   = "alb"
  })
}
