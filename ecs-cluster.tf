resource "aws_ecs_cluster" "public" {
  name = lookup(var.ecs_cluster_names, "public")
}

resource "aws_ecs_cluster" "appserver" {
  name = lookup(var.ecs_cluster_names, "appserver")
}

resource "aws_ecs_cluster" "dbserver" {
  name = lookup(var.ecs_cluster_names, "dbserver")
}
