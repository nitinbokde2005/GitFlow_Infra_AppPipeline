terraform {
  required_version = ">= 1.14.0"
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "=5.0.0"
    }


  }

  backend "azurerm" {
    resource_group_name  = "backend-rg"
    storage_account_name = "staccdev1234"
    container_name       = "dev"
    key                  = "prod.terraform.tfstate"
  }
}

# Configure the Microsoft Azure Provider
provider "azurerm" {
  features {}
}