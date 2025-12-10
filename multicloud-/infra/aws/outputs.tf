output "vpc_id" {
  description = "ID da VPC principal na AWS"
  value       = aws_vpc.vpc_techfusion.id
}

output "public_subnet_id" {
  description = "ID da subnet pública na AWS"
  value       = aws_subnet.subnet_public.id
}

output "raw_data_bucket_name" {
  description = "Nome do bucket S3 para dados brutos"
  value       = aws_s3_bucket.streaming_raw_data.bucket
}

output "dynamodb_table_name" {
  description = "Nome da tabela DynamoDB de sessões de streaming"
  value       = aws_dynamodb_table.streaming_sessions.name
}
