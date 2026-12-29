provider "aws" {
  region = var.aws_region

  default_tags {
    tags = {
      LAB = "01-Two-Tier-Network"
    }
  }
}

data "aws_availability_zones" "available" {
  state = "available"
}