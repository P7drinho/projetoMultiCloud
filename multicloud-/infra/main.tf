# -------------------------
# MÓDULO AWS
# -------------------------

module "aws" {
  source = "./aws"

  project_name = var.project_name
  environment  = var.environment
  aws_region   = var.aws_region
}

# -------------------------
# MÓDULO AZURE
# -------------------------

module "azure" {
  source = "./azure"

  project_name  = var.project_name
  environment   = var.environment
  location      = var.location
  azure_rg_name = var.azure_rg_name

  # Integração multicloud
  s3_bucket_name = module.aws.raw_data_bucket_name
}
