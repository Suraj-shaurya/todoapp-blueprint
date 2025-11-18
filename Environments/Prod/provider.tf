terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "4.49.0"
    }
  }

   backend "azurerm" {
    resource_group_name  = "rg_Backened"
    storage_account_name = "stgback"
    container_name       = "blobback"
    key                  = "prod.terraform.tfstate"
  }
}

provider "azurerm" {
  features {}
  subscription_id = "3ce6f46c-2ccc-4ab3-b3fe-cdd5ce3b12a7"
}