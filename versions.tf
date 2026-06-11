terraform {
  required_version = ">=1.1.0"
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = ">= 3.50.0"  # Updated to ensure encryption_at_host support and latest security features
    }
  }
}