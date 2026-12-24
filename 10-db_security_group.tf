resource "aws_security_group" "db_sg" {
  name   = "${var.environment}_db_sg"
  vpc_id = aws_vpc.vpc.id

  tags = {
    Name = "${var.environment}_db_sg"
  }
}

#Egress rule
resource "aws_vpc_security_group_egress_rule" "allow_outbound_traffic_ipv4" {
  security_group_id = aws_security_group.db_sg.id
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1" # semantically equivalent to all ports

  tags = {
    Name = "${var.environment}_egress_allow_all"
  }
}

#Ingress rule

resource "aws_vpc_security_group_ingress_rule" "db_allow_ssh" {
  security_group_id            = aws_security_group.db_sg.id
  cidr_ipv4                   = "0.0.0.0/0" 
  from_port                    = 22
  ip_protocol                  = "tcp"
  to_port                      = 22

  tags = {
    Name = "${var.environment}_db_ingress_allow_ssh"
  }
}

resource "aws_vpc_security_group_ingress_rule" "db_allow_mysql" {
  security_group_id            = aws_security_group.db_sg.id
  referenced_security_group_id = aws_security_group.ec2_sg.id
  from_port                    = 3306
  ip_protocol                  = "tcp"
  to_port                      = 3306

  tags = {
    Name = "${var.environment}_db_ingress_allow_mysql"
  }
}