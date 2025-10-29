resource "aws_autoscaling_group" "public" {
  name                 = "public-autoscaling-group"
  max_size             = 3
  min_size             = 1
  desired_capacity     = 2
  vpc_zone_identifier  = aws_subnet.public[*].id
  launch_configuration = aws_launch_configuration.webserver.name
  health_check_type    = "ELB"
}

resource "aws_autoscaling_group" "appserver" {
  name                 = "appserver-autoscaling-group"
  max_size             = 3
  min_size             = 1
  desired_capacity     = 2
  vpc_zone_identifier  = aws_subnet.private[*].id
  launch_configuration = aws_launch_configuration.appserver.name
  health_check_type    = "ELB"
}

resource "aws_autoscaling_group" "dbserver" {
  name                 = "dbserver-autoscaling-group"
  max_size             = 3
  min_size             = 1
  desired_capacity     = 2
  vpc_zone_identifier  = aws_subnet.database[*].id
  launch_configuration = aws_launch_configuration.dbserver.name
  health_check_type    = "ELB"
}
