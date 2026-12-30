resource "aws_instance" "app_server" {
  ami                         = data.aws_ami.ubuntu.id
  instance_type               = "t3.micro"
  vpc_security_group_ids      = [aws_security_group.app_server.id]
  subnet_id                   = aws_subnet.main_public[0].id
  associate_public_ip_address = true
  iam_instance_profile        = aws_iam_instance_profile.allow_session_manager.name

  tags = {
    Name = "My-App-Server"
  }
}

data "aws_ami" "ubuntu" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd-gp3/ubuntu-noble-24.04-amd64-server-*"]
  }

  filter {
    name   = "architecture"
    values = ["x86_64"]
  }
}