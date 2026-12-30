resource "aws_iam_instance_profile" "allow_session_manager" {
  name = "AllowSessionManagerProfile"
  role = aws_iam_role.allow_session_manager.name
}

resource "aws_iam_role" "allow_session_manager" {
  name               = "AllowSessionManagerRole"
  assume_role_policy = data.aws_iam_policy_document.assume_role.json
}

data "aws_iam_policy_document" "assume_role" {
  statement {
    actions = ["sts:AssumeRole"]

    principals {
      type        = "Service"
      identifiers = ["ec2.amazonaws.com"]
    }
  }
}

resource "aws_iam_policy_attachment" "ssm_core" {
  name       = "ec2-ssm-core"
  roles      = [aws_iam_role.allow_session_manager.name]
  policy_arn = "arn:aws:iam::aws:policy/AmazonSSMManagedInstanceCore"
}