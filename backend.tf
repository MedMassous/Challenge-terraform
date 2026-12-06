terraform {
  backend "s3" {
    bucket = "terraform-state-group1-tekup-2026"
    key    = "terraform.tfstate"
    region = "us-east-1"

  }
}