# terraform {
#   backend "azurerm" {
#   }
# }

# data "terraform_remote_state" "virtual_network" {
#   backend = "azurerm"
#   config = {
#     resource_group_name  = "rg-terraform-bootstrap"
#     storage_account_name = "ann04storageacctfstate"
#     container_name       = "ann04-terraform-state"
#     key                  = "us-east/rg-annalect-shared-infra/virtual_network/terraform.tfstate"

#   }
# }

