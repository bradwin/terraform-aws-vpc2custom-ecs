############################################################################
# AWS Configuration                                                        #
############################################################################
variable "aws_access_key" {
  description = "AWS access key"
  type        = string
  default     = null
}

variable "aws_secret_key" {
  description = "AWS secret access key"
  type        = string
  default     = null
}

variable "region" {
  description = "AWS region"
  type        = string
}

###########################  VPC Config ################################

variable "vpc_name" {
  description = "Name of VPC"
  type        = string
}

variable "vpc_cidr" {
  description = "VPC cidr block"
  type        = string
}

variable "availability_zones" {
  description = "List of availability zones"
  type        = list(string)
}

variable "private_subnets" {
  description = "List of private subnet CIDR blocks"
  type        = list(string)
}

variable "public_subnets" {
  description = "List of public subnet CIDR blocks"
  type        = list(string)
}

variable "database_subnets" {
  description = "List of database subnet CIDR blocks"
  type        = list(string)
}

###########################  ECS Config ################################

variable "ecs_cluster_names" {
  type = map(string)

  default = {
    public    = "public-cluster"
    appserver = "appserver-cluster"
    dbserver  = "dbserver-cluster"
  }
}

variable "ecs_key_pair_name" {
  description = "EC2 instance key pair name"
  type        = string
}

variable "ecs_ami" {
  type        = map(string)
  description = "Map of Amazon ECS-optimized AMIs per region"
}
