data "aws_iam_policy_document" "user_assume_role" {
  statement {
    actions = ["sts:AssumeRole"]

    principals {
      type        = "AWS"
      identifiers = [data.aws_caller_identity.current.arn]
    }
  }
}

data "aws_iam_policy_document" "s3_bucket_read_only" {
  statement {
    actions = [
      "s3:ListBucket"
    ]
    resources = [
      aws_s3_bucket.my_bucket.arn
    ]
  }

  statement {
    actions = [
      "s3:GetObject"
    ]
    resources = [
      "${aws_s3_bucket.my_bucket.arn}/*"
    ]
  }

  statement {
    actions = [
      "s3:ListAllMyBuckets"
    ]
    resources = ["*"]
  }
}

resource "aws_iam_role_policy" "s3_bucket_read_only_policy" {
  role   = aws_iam_role.read_only_role.id
  policy = data.aws_iam_policy_document.s3_bucket_read_only.json
}

resource "aws_iam_role" "read_only_role" {
  name               = "s3-read-only_role"
  assume_role_policy = data.aws_iam_policy_document.user_assume_role.json
}