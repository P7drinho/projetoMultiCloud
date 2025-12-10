resource "random_string" "suffix" {
  length  = 4
  upper   = false
  lower   = true
  numeric = true
  special = false
}

resource "azurerm_storage_account" "st_techfusion" {
  name                     = "sttfmc${random_string.suffix.result}"
  resource_group_name      = data.azurerm_resource_group.rg.name
  location                 = data.azurerm_resource_group.rg.location
  account_tier             = "Standard"
  account_replication_type = "LRS"
  min_tls_version          = "TLS1_2"

  tags = local.common_tags
}

resource "azurerm_storage_container" "cont_processed" {
  name                  = "processed-data"
  storage_account_name  = azurerm_storage_account.st_techfusion.name
  container_access_type = "private"
}
