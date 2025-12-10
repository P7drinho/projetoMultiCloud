resource "azurerm_service_plan" "asp_techfusion" {
  name                = "asp-${var.project_name}"
  location            = data.azurerm_resource_group.rg.location
  resource_group_name = data.azurerm_resource_group.rg.name
  os_type             = "Linux"
  sku_name            = "B1"

  tags = local.common_tags
}

resource "azurerm_linux_web_app" "app_techfusion" {
  name = "app-techfusion-multicloud-dev-${var.project_name}"
  location            = data.azurerm_resource_group.rg.location
  resource_group_name = data.azurerm_resource_group.rg.name
  service_plan_id     = azurerm_service_plan.asp_techfusion.id

  site_config {
    application_stack {
      node_version = "16-lts"
    }
  }

  app_settings = {
    "APP_ENV"              = var.environment
    "S3_RAW_BUCKET"        = var.s3_bucket_name
    "STORAGE_ACCOUNT_NAME" = azurerm_storage_account.st_techfusion.name
    "STORAGE_CONTAINER"    = azurerm_storage_container.cont_processed.name
  }

  tags = local.common_tags
}
