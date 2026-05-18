variable "aws_region" {
  description = "AWS region where resources will be created"
  type        = string
}

variable "project_id" {
  description = "Project identifier used for naming and tagging"
  type        = string
}

variable "instance_type" {
  description = "EC2 instance type for the Launch Template"
  type        = string
}

variable "key_pair_name" {
  description = "Name of the key pair for SSH access to EC2 instances"
  type        = string
}

variable "iam_instance_profile" {
  description = "Name of the IAM instance profile to attach to EC2 instances"
  type        = string
}

variable "asg_desired_capacity" {
  description = "Desired number of instances in the Auto Scaling Group"
  type        = number
}

variable "asg_min_size" {
  description = "Minimum number of instances in the Auto Scaling Group"
  type        = number
}

variable "asg_max_size" {
  description = "Maximum number of instances in the Auto Scaling Group"
  type        = number
}