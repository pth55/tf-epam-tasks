variable "aws_region" {
  description = "AWS region where resources will be created"
  type        = string
}

variable "project_id" {
  description = "Project identifier used for naming and tagging"
  type        = string
}

variable "instance_type" {
  description = "EC2 instance type for launch templates"
  type        = string
}

variable "blue_weight" {
  description = "Traffic weight for the Blue target group"
  type        = number
}

variable "green_weight" {
  description = "Traffic weight for the Green target group"
  type        = number
}

variable "asg_desired" {
  description = "Desired number of instances in each Auto Scaling Group"
  type        = number
}

variable "asg_min" {
  description = "Minimum number of instances in each Auto Scaling Group"
  type        = number
}

variable "asg_max" {
  description = "Maximum number of instances in each Auto Scaling Group"
  type        = number
}