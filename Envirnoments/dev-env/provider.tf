terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "4.56.0"
    }
  }
  backend "azurerm" {
    resource_group_name  = "rg-tfstate"
    storage_account_name = "terraguardtfstate"
    container_name       = "tfstate"
    key                  = "dev/terraform.tfstate"

  }
}

provider "azurerm" {
  features {}
  subscription_id = "eac08841-5119-4501-b5ac-82e7a5d29114"
}
