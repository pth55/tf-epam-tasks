variable "project_id" {
  description = "Project identifier used for naming"
  type        = string
}

variable "vpc_id" {
  description = "ID of the VPC where security groups will be created"
  type        = string
}

variable "allowed_ip_range" {
  description = "List of IP ranges allowed for SSH and HTTP access"
  type        = list(string)
}