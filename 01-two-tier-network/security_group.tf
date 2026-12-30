resource "aws_security_group" "app_server" {
  name   = "public-app-server"
  vpc_id = aws_vpc.main_vpc.id
}

resource "aws_vpc_security_group_ingress_rule" "allow_public_https" {
  security_group_id = aws_security_group.app_server.id
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "tcp"
  from_port         = 443
  to_port           = 443
}

resource "aws_vpc_security_group_egress_rule" "allow_public_https" {
  security_group_id = aws_security_group.app_server.id
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "tcp"
  from_port         = 443
  to_port           = 443
}

resource "aws_vpc_security_group_egress_rule" "allow_db_access" {
  security_group_id            = aws_security_group.app_server.id
  referenced_security_group_id = aws_security_group.db_instance.id
  ip_protocol                  = "tcp"
  from_port                    = 5432
  to_port                      = 5432
}

resource "aws_security_group" "db_instance" {
  name   = "private-db-instance"
  vpc_id = aws_vpc.main_vpc.id
}

resource "aws_vpc_security_group_ingress_rule" "allow_db_access" {
  security_group_id            = aws_security_group.db_instance.id
  referenced_security_group_id = aws_security_group.app_server.id
  ip_protocol                  = "tcp"
  from_port                    = 5432
  to_port                      = 5432
}