variable "project_name" {
  type = string
}

variable "environment" {
  type = string
}

variable "location" {
  type = string
}

variable "azure_rg_name" {
  type = string
}

# Integração AWS → Azure
variable "s3_bucket_name" {
  type = string
}
