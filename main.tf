resource "azurerm_linux_virtual_machine" "linux_virtual_machine" {
  name                            = var.vm_name
  computer_name                   = var.computer_name
  location                        = var.location
  resource_group_name             = var.resource_group_name
  size                            = var.size
  admin_username                  = var.admin_username
  admin_password                  = var.disable_password_authentication ? null : var.admin_password
  disable_password_authentication = var.disable_password_authentication
  network_interface_ids           = var.network_interface_ids
  patch_mode                      = var.patch_mode
  encryption_at_host_enabled      = var.encryption_at_host_enabled

  admin_ssh_key {
    username   = var.username
    public_key = var.public_key
  }

  os_disk {
    caching                 = var.caching
    storage_account_type    = var.storage_account_type
    disk_encryption_set_id  = var.disk_encryption_set_id
    write_accelerator_enabled = var.write_accelerator_enabled
  }

  dynamic "identity" {
    for_each = var.identity != null ? [1] : []
    content {
      type         = var.identity.type
      identity_ids = var.identity.identity_ids
    }
  }

  source_image_reference {
    publisher = var.publisher
    offer     = var.offer
    sku       = var.sku
    version   = var.source_image_reference_version
  }

  tags = merge(
    var.tags
  )
}