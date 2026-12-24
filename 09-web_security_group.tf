resource "aws_security_group" "ec2_sg" {
  name        = "EC2_Security_group"
  description = "Allow some traffic"
  vpc_id      = aws_vpc.vpc.id

  tags = {
    Name = "${var.environment}_ec2_sg"
  }
}

#Egress rule
resource "aws_vpc_security_group_egress_rule" "allow_all_traffic_ipv4" {
  security_group_id = aws_security_group.ec2_sg.id
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1" # semantically equivalent to all ports

  tags = {
    Name = "${var.environment}_egress_allow_all"
  }
}

#Ingress rule
resource "aws_vpc_security_group_ingress_rule" "allow_ssh" {
  security_group_id = aws_security_group.ec2_sg.id
  cidr_ipv4         = "0.0.0.0/0" #ideally should be a trusted source, only for demo
  from_port         = 22
  ip_protocol       = "tcp"
  to_port           = 22

  tags = {
    Name = "${var.environment}_web_ingress_allow_ssh"
  }
}

resource "aws_vpc_security_group_ingress_rule" "web_allow_mysql" {
  security_group_id            = aws_security_group.ec2_sg.id
  cidr_ipv4                    = "0.0.0.0/0"
  from_port                    = 3306
  ip_protocol                  = "tcp"
  to_port                      = 3306
}

# TCP 80 from the internet{
resource "aws_vpc_security_group_ingress_rule" "web_allow_http" {
  security_group_id = aws_security_group.ec2_sg.id
  cidr_ipv4         = "0.0.0.0/0"
  from_port         = 80
  ip_protocol       = "tcp"
  to_port           = 80

  tags = {
    Name = "${var.environment}_web_ingress_allow_http"
  }
}

# TCP 443 from the internet
resource "aws_vpc_security_group_ingress_rule" "web_allow_https" {
  security_group_id = aws_security_group.ec2_sg.id
  cidr_ipv4         = "0.0.0.0/0"
  from_port         = 443
  ip_protocol       = "tcp"
  to_port           = 443


  tags = {
    Name = "${var.environment}_web_ingress_allow_mysql"
  }
}