# Test configuration for the updated Linux Virtual Machine module
# This simplified example works with the updated module and demonstrates security best practices

# Create a network interface for testing (simplified)
resource "azurerm_network_interface" "test_nic" {
  name                = "nic-test-vm"
  location            = local.resource_group_location
  resource_group_name = local.resource_group_name

  ip_configuration {
    name                          = "testconfiguration1"
    subnet_id                     = null  # Set to actual subnet ID in production
    private_ip_address_allocation = "Dynamic"
  }

  tags = local.tags
}

# Generate a test SSH key pair (for testing only - use Key Vault in production)
resource "tls_private_key" "test_key" {
  algorithm = "RSA"
  rsa_bits  = 4096
}

# Example 1: Basic secure VM with SSH authentication only
module "linux_virtual_machine_01" {
  source = "/Users/rajesh.beri/Desktop/Kubernetes/github-accounts/terraform-azure-linux-virtual-machine"

  vm_name                         = "vm-secure-test-01"
  computer_name                   = "vmtest01"
  location                        = local.resource_group_location
  resource_group_name             = local.resource_group_name
  size                            = "Standard_B2s"
  admin_username                  = "azureuser"
  disable_password_authentication = true  # SSH key-only (recommended)
  network_interface_ids           = [azurerm_network_interface.test_nic.id]
  username                        = "azureuser"
  public_key                      = tls_private_key.test_key.public_key_openssh

  # Encryption configuration
  encryption_at_host_enabled = true

  # OS configuration
  caching              = "ReadWrite"
  storage_account_type = "Premium_LRS"
  publisher            = "Canonical"
  offer                = "0001-com-ubuntu-server-focal"
  sku                  = "20_04-lts-gen2"
  source_image_reference_version = "latest"

  # Security and patching
  patch_mode = "AutomaticByPlatform"

  # Optional: Enable managed identity for secure Azure service authentication
  # Uncomment to use SystemAssigned managed identity
  identity = {
    type         = "SystemAssigned"
    identity_ids = []
  }

  tags = merge(
    local.tags,
    {
      "security-classification" = "internal"
      "authentication-method"   = "ssh-key-only"
      "encryption-enabled"      = "true"
      "patching-enabled"        = "true"
      "managed-identity"        = "true"
      "environment"             = "test"
    }
  )

  depends_on = [azurerm_network_interface.test_nic]
}

# Example 2: Alternative - VM with both authentication methods (for migration)
# Uncomment to test backwards compatibility
/*
module "linux_virtual_machine_02_legacy" {
  source = "../../"

  vm_name                         = "vm-legacy-test-02"
  computer_name                   = "vmtest02"
  location                        = local.resource_group_location
  resource_group_name             = local.resource_group_name
  size                            = "Standard_B2s"
  admin_username                  = "azureuser"
  admin_password                  = "ChangeMe@123456"  # Not recommended - for testing only
  disable_password_authentication = false  # Allow both SSH and password
  network_interface_ids           = [azurerm_network_interface.test_nic.id]
  username                        = "azureuser"
  public_key                      = tls_private_key.test_key.public_key_openssh

  caching              = "ReadWrite"
  storage_account_type = "Premium_LRS"
  publisher            = "Canonical"
  offer                = "0001-com-ubuntu-server-focal"
  sku                  = "20_04-lts-gen2"
  source_image_reference_version = "latest"
  patch_mode           = "AutomaticByOS"

  tags = merge(
    local.tags,
    {
      "security-classification" = "internal"
      "environment"             = "test"
    }
  )
}
*/
