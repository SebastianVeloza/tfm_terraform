terraform {
  backend "azurerm" {
    resource_group_name  = "RG-TFM"
    storage_account_name = "sttfm"
    container_name       = "cnterraformtfm"
    key                  = "terraform.tfstate"
  }
}
