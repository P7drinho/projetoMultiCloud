resource "aws_vpc" "vpc_techfusion" {
  cidr_block           = var.vpc_cidr_block
  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = local.common_tags
}

resource "aws_subnet" "subnet_public" {
  vpc_id = aws_vpc.vpc_techfusion.id

  # Deriva a subnet a partir do CIDR da VPC
  cidr_block              = cidrsubnet(var.vpc_cidr_block, 8, 1)
  map_public_ip_on_launch = true

  tags = merge(local.common_tags, {
    role = "public-subnet"
  })
}
