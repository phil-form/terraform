terraform {
  backend "azurerm" {
    resource_group_name  = "rg-tf-backend"
    storage_account_name = "sttftfstate"
    container_name       = "tfstate"
    key                  = "envs/dev/terraform.tfstate"
  }
}
