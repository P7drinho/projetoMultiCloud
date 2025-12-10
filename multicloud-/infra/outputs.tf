# -------------------------
# OUTPUTS DOS MÓDULOS
# -------------------------

### AWS
output "aws_vpc_id" {
  value       = module.aws.vpc_id
  description = "ID da VPC principal na AWS"
}

output "aws_public_subnet_id" {
  value       = module.aws.public_subnet_id
  description = "ID da subnet pública na AWS"
}

output "aws_s3_bucket_name" {
  value       = module.aws.raw_data_bucket_name
  description = "Nome do bucket S3 que armazena dados brutos"
}

output "aws_dynamodb_table" {
  value       = module.aws.dynamodb_table_name
  description = "Nome da tabela DynamoDB usada na ingestão"
}

### AZURE
output "azure_rg_name" {
  value       = module.azure.resource_group_name
  description = "Nome do Resource Group principal da Azure"
}

output "azure_vnet_name" {
  value       = module.azure.vnet_name
  description = "Nome da Virtual Network criada no Azure"
}

output "azure_subnet_app" {
  value       = module.azure.subnet_app_name
  description = "Nome da subnet utilizada pela aplicação no Azure"
}

output "azure_storage_account" {
  value       = module.azure.storage_account_name
  description = "Storage Account da camada de processamento"
}

output "azure_storage_container" {
  value       = module.azure.storage_container_name
  description = "Container da Storage Account do Azure"
}

output "azure_web_app_hostname" {
  value       = module.azure.web_app_default_hostname
  description = "Hostname público da aplicação Web na Azure"
}
