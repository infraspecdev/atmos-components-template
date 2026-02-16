# ---------------------------------------------------------------------------
# Remote State: Read outputs from the s3-bucket component
# ---------------------------------------------------------------------------
# This is the Atmos pattern for cross-component data sharing.
# The s3-bucket component must be deployed BEFORE this ALB component.
# ---------------------------------------------------------------------------

data "terraform_remote_state" "s3_bucket" {
  backend = "s3"

  config = {
    bucket = "your-terraform-state-bucket"
    key    = "${var.stage}/${var.environment}/${var.access_logs_s3_bucket_component_name}/terraform.tfstate"
    region = var.aws_region
  }
}
