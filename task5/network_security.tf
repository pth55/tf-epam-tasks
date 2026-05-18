data "aws_instance" "public_instance" {
  instance_id = var.public_instance_id
}

data "aws_instance" "private_instance" {
  instance_id = var.private_instance_id
}

resource "aws_security_group" "ssh_sg" {
  name   = "${var.project_id}-ssh-sg"
  vpc_id = var.vpc_id

  tags = {
    Project = var.project_id
  }
}

resource "aws_security_group_rule" "ssh_ingress_ssh_sg" {
  security_group_id = aws_security_group.ssh_sg.id
  type              = "ingress"
  from_port         = 22
  to_port           = 22
  protocol          = "tcp"
  cidr_blocks       = var.allowed_ip_range
}

resource "aws_security_group_rule" "icmp_ingress_ssh_sg" {
  security_group_id = aws_security_group.ssh_sg.id
  type              = "ingress"
  from_port         = -1
  to_port           = -1
  protocol          = "icmp"
  cidr_blocks       = var.allowed_ip_range
}

resource "aws_security_group_rule" "ssh_sg_egress" {
  security_group_id = aws_security_group.ssh_sg.id
  type              = "egress"
  from_port         = 0
  to_port           = 0
  protocol          = "-1"
  cidr_blocks       = ["0.0.0.0/0"]
}

resource "aws_security_group" "http_sg" {
  name   = "${var.project_id}-public-http-sg"
  vpc_id = var.vpc_id

  tags = {
    Project = var.project_id
  }
}

resource "aws_security_group_rule" "http_ingress_http_sg" {
  security_group_id = aws_security_group.http_sg.id
  type              = "ingress"
  from_port         = var.public_instance_port
  to_port           = var.public_instance_port
  protocol          = "tcp"
  cidr_blocks       = var.allowed_ip_range
}

resource "aws_security_group_rule" "icmp_ingress_http_sg" {
  security_group_id = aws_security_group.http_sg.id
  type              = "ingress"
  from_port         = -1
  to_port           = -1
  protocol          = "icmp"
  cidr_blocks       = var.allowed_ip_range
}

resource "aws_security_group_rule" "http_egress" {
  security_group_id = aws_security_group.http_sg.id
  type              = "egress"
  from_port         = 0
  to_port           = 0
  protocol          = "-1"
  cidr_blocks       = ["0.0.0.0/0"]
}

resource "aws_security_group" "private_http_sg" {
  name   = "${var.project_id}-private-http-sg"
  vpc_id = var.vpc_id

  tags = {
    Project = var.project_id
  }
}

resource "aws_security_group_rule" "http_ingress_private_http_sg" {
  security_group_id        = aws_security_group.private_http_sg.id
  type                     = "ingress"
  from_port                = var.private_instance_port
  to_port                  = var.private_instance_port
  protocol                 = "tcp"
  source_security_group_id = aws_security_group.http_sg.id
}

resource "aws_security_group_rule" "icmp_ingress_private_http_sg" {
  security_group_id        = aws_security_group.private_http_sg.id
  type                     = "ingress"
  from_port                = -1
  to_port                  = -1
  protocol                 = "icmp"
  source_security_group_id = aws_security_group.http_sg.id
}

resource "aws_security_group_rule" "private_http_egress" {
  security_group_id = aws_security_group.private_http_sg.id
  type              = "egress"
  from_port         = 0
  to_port           = 0
  protocol          = "-1"
  cidr_blocks       = ["0.0.0.0/0"]
}

resource "aws_network_interface_sg_attachment" "public_instance_ssh_sg" {
  security_group_id    = aws_security_group.ssh_sg.id
  network_interface_id = data.aws_instance.public_instance.network_interface_id
}

resource "aws_network_interface_sg_attachment" "public_instance_http_sg" {
  security_group_id    = aws_security_group.http_sg.id
  network_interface_id = data.aws_instance.public_instance.network_interface_id
}

resource "aws_network_interface_sg_attachment" "private_instance_ssh_sg" {
  security_group_id    = aws_security_group.ssh_sg.id
  network_interface_id = data.aws_instance.private_instance.network_interface_id
}

resource "aws_network_interface_sg_attachment" "private_instance_http_sg" {
  security_group_id    = aws_security_group.private_http_sg.id
  network_interface_id = data.aws_instance.private_instance.network_interface_id
}