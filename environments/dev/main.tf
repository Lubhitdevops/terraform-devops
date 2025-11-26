provider "azurerm" {
  features {}
}

module "rg" {
  source   = "../../modules/resource_group"
  rg_name  = var.rg_name
  location = var.location
}

module "web_app" {
  source       = "../../modules/web_app"
  rg_name      = module.rg.rg_name
  location     = var.location
  app_name     = var.app_name
}

module "postgres" {
  source         = "../../modules/postgres"
  rg_name        = module.rg.rg_name
  location       = var.location
  db_name        = var.db_name
  admin_user     = var.admin_user
  admin_password = var.admin_password
}

module "pe_postgres" {
  source             = "../../modules/private_endpoint"
  rg_name            = module.rg.rg_name
  location           = var.location
  subnet_id          = var.subnet_id
  target_resource_id = module.postgres.db_fqdn
  name               = "postgres"
}
