##############################################################################
# PUBLIC Zone Load Balancing
##############################################################################
resource "aws_lb" "public" {
  name               = "public-load-balancer"
  load_balancer_type = "application"
  security_groups    = [aws_security_group.public_alb.id]
  subnets            = aws_subnet.public[*].id
}

resource "aws_lb_target_group" "public" {
  name     = "public-ecs-target-group"
  port     = 80
  protocol = "HTTP"
  vpc_id   = aws_vpc.main.id

  health_check {
    healthy_threshold   = 5
    unhealthy_threshold = 2
    interval            = 30
    matcher             = "200"
    path                = "/"
    port                = "traffic-port"
    protocol            = "HTTP"
    timeout             = 5
  }

  tags = {
    Name = "public-ecs-target-group"
  }
}

resource "aws_lb_listener" "public" {
  load_balancer_arn = aws_lb.public.arn
  port              = 80
  protocol          = "HTTP"

  default_action {
    target_group_arn = aws_lb_target_group.public.arn
    type             = "forward"
  }
}

##############################################################################
# App Servers Load Balancing
##############################################################################
resource "aws_lb" "appservers" {
  name               = "appservers-load-balancer"
  load_balancer_type = "application"
  security_groups    = [aws_security_group.appservers_alb.id]
  subnets            = aws_subnet.private[*].id
}

resource "aws_lb_target_group" "appservers" {
  name     = "appservers-ecs-target-group"
  port     = 80
  protocol = "HTTP"
  vpc_id   = aws_vpc.main.id

  health_check {
    healthy_threshold   = 5
    unhealthy_threshold = 2
    interval            = 30
    matcher             = "200"
    path                = "/"
    port                = "traffic-port"
    protocol            = "HTTP"
    timeout             = 5
  }

  tags = {
    Name = "appservers-ecs-target-group"
  }
}

resource "aws_lb_listener" "appservers" {
  load_balancer_arn = aws_lb.appservers.arn
  port              = 80
  protocol          = "HTTP"

  default_action {
    target_group_arn = aws_lb_target_group.appservers.arn
    type             = "forward"
  }
}

##############################################################################
# DB Servers Load Balancing
##############################################################################
resource "aws_lb" "dbservers" {
  name               = "dbservers-load-balancer"
  load_balancer_type = "application"
  security_groups    = [aws_security_group.dbservers_alb.id]
  subnets            = aws_subnet.database[*].id
}

resource "aws_lb_target_group" "dbservers" {
  name     = "dbservers-ecs-target-group"
  port     = 80
  protocol = "HTTP"
  vpc_id   = aws_vpc.main.id

  health_check {
    healthy_threshold   = 5
    unhealthy_threshold = 2
    interval            = 30
    matcher             = "200"
    path                = "/"
    port                = "traffic-port"
    protocol            = "HTTP"
    timeout             = 5
  }

  tags = {
    Name = "dbservers-ecs-target-group"
  }
}

resource "aws_lb_listener" "dbservers" {
  load_balancer_arn = aws_lb.dbservers.arn
  port              = 80
  protocol          = "HTTP"

  default_action {
    target_group_arn = aws_lb_target_group.dbservers.arn
    type             = "forward"
  }
}
