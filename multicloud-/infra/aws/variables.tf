variable "project_name" {
  type = string
}

variable "environment" {
  type = string
}

variable "aws_region" {
  type = string
}

# Opcional: deixar o CIDR configurável
variable "vpc_cidr_block" {
  type        = string
  default     = "10.20.0.0/16"
  description = "CIDR da VPC principal na AWS"
}
