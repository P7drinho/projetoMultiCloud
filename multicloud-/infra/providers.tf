terraform {
  required_version = ">= 1.3.0"

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.0"
    }

    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "azurerm" {
  features {}
  subscription_id = "c3aa066d-fe51-4a1f-8740-f020034f96c9"
  tenant_id       = "4fc595df-4d96-4ea3-83fe-7d4d25fa8089"
}

provider "aws" {
  region = var.aws_region

  default_tags {
    tags = local.common_tags
  }
}
