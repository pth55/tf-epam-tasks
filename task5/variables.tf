variable "vpc_name" {
  description = "Name of the VPC"
  type        = string
}

variable "vpc_id" {
  description = "VPC ID"
  type        = string
}

variable "vpc_cidr" {
  description = "CIDR block of the VPC"
  type        = string
}

variable "public_subnet_name" {
  description = "Name of the public subnet"
  type        = string
}

variable "public_subnet_id" {
  description = "Public subnet ID"
  type        = string
}

variable "private_subnet_name" {
  description = "Name of the private subnet"
  type        = string
}

variable "private_subnet_id" {
  description = "Private subnet ID"
  type        = string
}

variable "public_instance_name" {
  description = "Name of the public EC2 instance"
  type        = string
}

variable "public_instance_id" {
  description = "Public EC2 instance ID"
  type        = string
}

variable "public_instance_port" {
  description = "Port used by public EC2 instance"
  type        = number
}

variable "private_instance_name" {
  description = "Name of the private EC2 instance"
  type        = string
}

variable "private_instance_id" {
  description = "Private EC2 instance ID"
  type        = string
}

variable "private_instance_port" {
  description = "Port used by private EC2 instance"
  type        = number
}
variable "aws_region" {
  description = "AWS region to deploy resources"
  type        = string
}

variable "project_id" {
  description = "ID of the project"
  type        = string
}

variable "allowed_ip_range" {
  description = "allowed_ip_range"
  type        = list(string)
}

