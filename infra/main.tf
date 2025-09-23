provider "azurerm" {
  subscription_id = var.AZURE_SUB_ID
  features {}
}

#Creating a new resource group

resource "azurerm_resource_group" "rgroup" {
    name = "rg-terraform-resource"
    location = "East Asia"

}

#create a storage account
resource "azurerm_storage_account" "storage_account" {
  name                     = "terraformstorageazure90"
  resource_group_name      = azurerm_resource_group.rgroup.name
  location                 = azurerm_resource_group.rgroup.location
  account_tier             = "Standard"
  account_replication_type = "LRS"
  account_kind             = "StorageV2"
}

# Add static website configuration
resource "azurerm_storage_account_static_website" "static_website" {
  storage_account_id = azurerm_storage_account.storage_account.id
  index_document     = "index.html"
}
#Add index file to the storage account
resource "azurerm_storage_blob" "blob" {
  name                   = "index.html"
  storage_account_name   = azurerm_storage_account.storage_account.name
  storage_container_name = "$web"
  type                   = "Block"
  content_type           = "text/html"
  source_content         = "<h1> This static web hosted on azure by terraform</h1>"
  depends_on = [ azurerm_storage_account_static_website.static_website ]
}