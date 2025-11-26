resource "azurerm_postgresql_flexible_server" "db" {
  name                     = var.db_name
  resource_group_name      = var.rg_name
  location                 = var.location
  version                  = "13"
  administrator_login      = var.admin_user
  administrator_password   = var.admin_password
  sku_name                 = "B_Standard_B1ms"
  storage_mb               = 32768
  backup_retention_days    = 7
  public_network_access_enabled = false
}
