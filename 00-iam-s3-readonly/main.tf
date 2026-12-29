provider "aws" {
  region = "ap-southeast-1"

  default_tags {
    tags = {
      Purpose = "IAM-Lab"
    }
  }
}

data "aws_caller_identity" "current" {}