provider "azurerm" {
  features{}
}

#Creating a new resource group

resource "azurerm_resource_group" "rgroup" {
    name = "rg-terraform-resource"
    location = "East Asia"
}