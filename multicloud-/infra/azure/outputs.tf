output "resource_group_name" {
  value = data.azurerm_resource_group.rg.name
}

output "resource_group_location" {
  value = data.azurerm_resource_group.rg.location
}

output "vnet_name" {
  value = azurerm_virtual_network.vnet_techfusion.name
}

output "subnet_app_name" {
  value = azurerm_subnet.subnet_app.name
}

output "storage_account_name" {
  value = azurerm_storage_account.st_techfusion.name
}

output "storage_container_name" {
  value = azurerm_storage_container.cont_processed.name
}

output "web_app_default_hostname" {
  value = azurerm_linux_web_app.app_techfusion.default_hostname
}
