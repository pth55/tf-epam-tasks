variable "project_id" {
  description = "Project identifier used for naming"
  type        = string
}

variable "subnet_ids" {
  description = "List of subnet IDs for the ASG and ALB"
  type        = list(string)
}

variable "ssh_sg_id" {
  description = "ID of the SSH security group"
  type        = string
}

variable "public_http_sg_id" {
  description = "ID of the public HTTP security group for the ALB"
  type        = string
}

variable "private_http_sg_id" {
  description = "ID of the private HTTP security group for instances"
  type        = string
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
}

variable "vpc_id" {
  description = "ID of the VPC"
  type        = string
}