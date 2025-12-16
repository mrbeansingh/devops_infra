module "rg" {
  source         = "../../Module/Resource_group/azurerm_resource_group"
  resource_group = var.resource_group
}

module "storage" {
  depends_on = [ module.rg ]
  source          = "../../Module/Storage/storage-account"
  storage_account = var.storage_account

}
