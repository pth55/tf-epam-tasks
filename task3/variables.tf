# variable "vpc_name" {
#   description = "Name of the existing VPC"
#   type        = string
# }

# variable "sg_name" {
#   description = "Name of the existing security group"
#   type        = string
# }

# variable "ami_id" {
#   description = "AMI ID for the EC2 instance"
#   type        = string
# }

# variable "instance_type" {
#   description = "EC2 instance type"
#   type        = string
# }

# variable "ec2_name" {
#   description = "Name tag for the EC2 instance"
#   type        = string
# }

# variable "ssh_key" {
#   description = "Provides custom public SSH key"
#   type        = string
# }

variable "aws_region" {
  description = "AWS region to deploy resources"
  type        = string
}

variable "project_id" {
  description = "ID of the project"
  type        = string
}

variable "bucket_name" {
  description = "S3 Bucket name"
  type        = string
}