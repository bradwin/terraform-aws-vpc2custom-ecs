##########################################################################
# Web Servers
##########################################################################
resource "aws_ecs_task_definition" "nginx" {
  family                   = "nginx"
  requires_compatibilities = ["EC2"]
  network_mode             = "bridge"

  container_definitions = jsonencode([
    {
      name      = "nginx"
      image     = "nginx:latest"
      memory    = 256
      cpu       = 256
      essential = true
      portMappings = [
        {
          containerPort = 80
          hostPort      = 80
          protocol      = "tcp"
        }
      ]
    }
  ])
}

resource "aws_ecs_service" "web_server" {
  name            = "web-server-service"
  cluster         = aws_ecs_cluster.public.id
  task_definition = aws_ecs_task_definition.nginx.arn
  desired_count   = 2

  load_balancer {
    target_group_arn = aws_lb_target_group.public.arn
    container_port   = 80
    container_name   = "nginx"
  }
}

##########################################################################
# App Servers
##########################################################################
resource "aws_ecs_task_definition" "tomcat" {
  family                   = "tomcat"
  requires_compatibilities = ["EC2"]
  network_mode             = "bridge"

  container_definitions = jsonencode([
    {
      name      = "tomcat-webserver"
      image     = "tomcat"
      memory    = 256
      cpu       = 256
      essential = true
      portMappings = [
        {
          containerPort = 8080
          hostPort      = 8080
          protocol      = "tcp"
        }
      ]
    }
  ])
}

resource "aws_ecs_service" "tomcat_server" {
  name            = "tomcat-server-service"
  cluster         = aws_ecs_cluster.appserver.id
  task_definition = aws_ecs_task_definition.tomcat.arn
  desired_count   = 2

  load_balancer {
    target_group_arn = aws_lb_target_group.appservers.arn
    container_port   = 8080
    container_name   = "tomcat-webserver"
  }
}

##########################################################################
# DB Servers
##########################################################################
resource "aws_ecs_task_definition" "mysql" {
  family                   = "mysql"
  requires_compatibilities = ["EC2"]
  network_mode             = "bridge"

  container_definitions = jsonencode([
    {
      name      = "mysql"
      image     = "mysql"
      memory    = 256
      cpu       = 256
      essential = true
      portMappings = [
        {
          containerPort = 3306
          hostPort      = 3306
          protocol      = "tcp"
        }
      ]
      environment = [
        {
          name  = "MYSQL_ROOT_PASSWORD"
          value = "password"
        }
      ]
    }
  ])
}

resource "aws_ecs_service" "mysql_server" {
  name            = "mysql-server-service"
  cluster         = aws_ecs_cluster.dbserver.id
  task_definition = aws_ecs_task_definition.mysql.arn
  desired_count   = 2

  load_balancer {
    target_group_arn = aws_lb_target_group.dbservers.arn
    container_port   = 3306
    container_name   = "mysql"
  }
}
