data "aws_vpc" "main" {
  filter {
    name   = "tag:Name"
    values = ["${var.project_id}-vpc"]
  }
}


data "aws_subnets" "public" {
  filter {
    name   = "tag:Name"
    values = ["${var.project_id}-public-subnet1", "${var.project_id}-public-subnet2"]
  }
}

data "aws_security_group" "ssh" {
  filter {
    name   = "tag:Name"
    values = ["${var.project_id}-sg-ssh"]
  }
}

data "aws_security_group" "http" {
  filter {
    name   = "tag:Name"
    values = ["${var.project_id}-sg-http"]
  }
}

data "aws_security_group" "lb" {
  filter {
    name   = "tag:Name"
    values = ["${var.project_id}-sg-lb"]
  }
}

data "aws_ami" "amazon_linux" {
  most_recent = true
  owners      = ["amazon"]
  filter {
    name   = "name"
    values = ["al2023-ami-*-x86_64"]
  }
}


resource "aws_lb" "alb" {
  name               = "${var.project_id}-lb"
  internal           = false
  load_balancer_type = "application"
  security_groups    = [data.aws_security_group.lb.id]
  subnets            = data.aws_subnets.public.ids
}

resource "aws_lb_target_group" "blue_tg" {
  name        = "${var.project_id}-blue-tg"
  port        = 80
  target_type = "instance"
  protocol    = "HTTP"
  vpc_id      = data.aws_vpc.main.id
}

resource "aws_lb_target_group" "green_tg" {
  name        = "${var.project_id}-green-tg"
  port        = 80
  target_type = "instance"
  protocol    = "HTTP"
  vpc_id      = data.aws_vpc.main.id
}


resource "aws_lb_listener" "front_end" {
  load_balancer_arn = aws_lb.alb.arn
  port              = "80"
  protocol          = "HTTP"

  default_action {
    type = "forward"

    forward {
      target_group {
        arn    = aws_lb_target_group.blue_tg.arn
        weight = var.blue_weight
      }
      target_group {
        arn    = aws_lb_target_group.green_tg.arn
        weight = var.green_weight
      }
    }
  }
}

resource "aws_launch_template" "blue_tmp" {
  name          = "${var.project_id}-blue-template"
  instance_type = var.instance_type
  image_id      = data.aws_ami.amazon_linux.id
  user_data = base64encode(<<-EOF
    #!/bin/bash
    yum update -y
    yum install -y httpd
    systemctl enable httpd
    systemctl start httpd
    echo "<h1>Blue Environment</h1>" > /var/www/html/index.html
  EOF
  )


  network_interfaces {
    associate_public_ip_address = true
    security_groups             = [data.aws_security_group.ssh.id, data.aws_security_group.http.id]
    delete_on_termination       = true
  }

  tags = {
    Name    = "${var.project_id}-blue-template"
    Project = var.project_id
  }

}

resource "aws_launch_template" "green_tmp" {
  name = "${var.project_id}-green-template"

  instance_type = var.instance_type
  image_id      = data.aws_ami.amazon_linux.id
  user_data = base64encode(<<-EOF
    #!/bin/bash
    yum update -y
    yum install -y httpd
    systemctl enable httpd
    systemctl start httpd
    echo "<h1>Green Environment</h1>" > /var/www/html/index.html
  EOF
  )


  network_interfaces {
    associate_public_ip_address = true
    security_groups             = [data.aws_security_group.ssh.id, data.aws_security_group.http.id]
    delete_on_termination       = true
  }

  tags = {
    Name    = "${var.project_id}-green-template"
    Project = var.project_id
  }
}


resource "aws_autoscaling_group" "green_asg" {
  name             = "${var.project_id}-green-asg"
  desired_capacity = var.asg_desired
  max_size         = var.asg_max
  min_size         = var.asg_min

  vpc_zone_identifier = data.aws_subnets.public.ids # MISSING

  launch_template {
    id      = aws_launch_template.green_tmp.id # was foobar
    version = "$Latest"
  }

  lifecycle {
    ignore_changes = [load_balancers, target_group_arns]
  }

  tag {
    key                 = "Project"
    value               = var.project_id
    propagate_at_launch = true
  }

}

resource "aws_autoscaling_group" "blue_asg" {
  name             = "${var.project_id}-blue-asg"
  desired_capacity = var.asg_desired
  max_size         = var.asg_max
  min_size         = var.asg_min

  vpc_zone_identifier = data.aws_subnets.public.ids # MISSING

  launch_template {
    id      = aws_launch_template.blue_tmp.id # was foobar
    version = "$Latest"
  }

  lifecycle {
    ignore_changes = [load_balancers, target_group_arns]
  }

  tag {
    key                 = "Project"
    value               = var.project_id
    propagate_at_launch = true
  }
}


resource "aws_autoscaling_attachment" "blue" {
  autoscaling_group_name = aws_autoscaling_group.blue_asg.name
  lb_target_group_arn    = aws_lb_target_group.blue_tg.arn # not alb arn
}

resource "aws_autoscaling_attachment" "green" {
  autoscaling_group_name = aws_autoscaling_group.green_asg.name
  lb_target_group_arn    = aws_lb_target_group.green_tg.arn # not alb arn
}