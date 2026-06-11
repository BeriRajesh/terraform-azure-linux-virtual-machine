config {
  module = true
  force = false
}

# Security-focused TFLint rules
rule "azurerm_linux_virtual_machine_encryption_at_host" {
  enabled = true
}

rule "azurerm_vm_uses_managed_disks" {
  enabled = true
}

# Best practice rules
rule "terraform_naming_convention" {
  enabled = true
}

rule "terraform_documented_variables" {
  enabled = true
}

rule "terraform_documented_outputs" {
  enabled = true
}

plugin "azurerm" {
  enabled = true
  version = "0.21.0"
  source  = "github.com/terraform-linters/tflint-ruleset-azurerm"
}

# Enforce strong authentication settings
plugin "terraform" {
  enabled = true
  source  = "github.com/terraform-linters/tflint-ruleset-terraform"
  version = "0.4.0"
}