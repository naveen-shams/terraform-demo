variable "region" {
  description = "AWS region"
  type        = string
  default     = "ap-south-1"
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.micro"
}

variable "ami" {
  description = "AMI ID. Empty means the newest Ubuntu 24.04"
  type        = string
  default     = ""
}

variable "project_name" {
  description = "Name used in the tags"
  type        = string
  default     = "terraform-demo"
}
