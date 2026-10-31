
variable "aws_region" {
  description = "The AWS region to deploy resources"
  type        = string
}

variable "ami_id" {
  description = "The ubuntu AMI ID for the dev EC2 instance"
  type        = string
}

variable "environment" {
  description = "The environment for the dev EC2 instance"
  type        = string
}
