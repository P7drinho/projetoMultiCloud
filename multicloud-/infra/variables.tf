variable "project_name" {
  type        = string
  default     = "techfusion-multicloud"
  description = "Nome do projeto"
}

variable "environment" {
  type        = string
  default     = "dev"
  description = "Ambiente (dev, homol, prod)"
}

variable "location" {
  type        = string
  default     = "eastus2"
  description = "Região da Azure"
}

variable "aws_region" {
  type        = string
  default     = "us-east-2"
  description = "Região da AWS"
}

variable "azure_rg_name" {
  type        = string
  description = "Nome do Resource Group da Azure"
  default     = "rg-techfusion"
}

locals {
  common_tags = {
    project     = var.project_name
    environment = var.environment
    managed_by  = "terraform"
  }
}
