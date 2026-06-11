variable "vm_name" {
  type        = string
  default     = null
  description = "The name of the linux Virtual Machine. Changing this forces a new resource to be created"

  validation {
    condition     = var.vm_name == null || length(var.vm_name) > 0
    error_message = "VM name must not be empty if specified"
  }
}

variable "computer_name" {
  type        = string
  default     = null
  description = "Specifies the Hostname which should be used for this Virtual Machine. If unspecified this defaults to the value for the name field. If the value of the name field is not a valid computer_name, then you must specify computer_name. Changing this forces a new resource to be created"

  validation {
    condition     = var.computer_name == null || can(regex("^[a-zA-Z0-9-]{1,15}$", var.computer_name))
    error_message = "Computer name must be 1-15 alphanumeric characters and hyphens"
  }
}

variable "location" {
  type        = string
  default     = null
  description = "The Azure location where the linux Virtual Machine should exist. Changing this forces a new resource to be created"

  validation {
    condition     = var.location == null || length(var.location) > 0
    error_message = "Location must not be empty if specified"
  }
}

variable "resource_group_name" {
  type        = string
  default     = null
  description = "The name of the Resource Group in which the linux Virtual Machine should be exist. Changing this forces a new resource to be created"

  validation {
    condition     = var.resource_group_name == null || length(var.resource_group_name) > 0
    error_message = "Resource group name must not be empty if specified"
  }
}

variable "network_interface_ids" {
  type        = list(string)
  default     = null
  description = "A list of Network Interface IDs which should be attached to this Virtual Machine. The first Network Interface ID in this list will be the Primary Network Interface on the Virtual Machine"

  validation {
    condition     = var.network_interface_ids == null || length(var.network_interface_ids) > 0
    error_message = "At least one network interface ID must be specified"
  }
}

variable "size" {
  type        = string
  default     = null
  description = "The SKU which should be used for this Virtual Machine, such as Standard_F2"

  validation {
    condition     = var.size == null || length(var.size) > 0
    error_message = "VM size must not be empty if specified"
  }
}

variable "admin_username" {
  type        = string
  default     = null
  description = "The username of the local administrator used for the Virtual Machine. Changing this forces a new resource to be created. This field is optional if using SSH key authentication"

  validation {
    condition     = var.admin_username == null || can(regex("^[a-zA-Z0-9_-]{1,32}$", var.admin_username))
    error_message = "Admin username must be 1-32 alphanumeric characters, underscores, and hyphens"
  }
}

variable "admin_password" {
  type        = string
  default     = null
  sensitive   = true
  description = "DEPRECATED: The Password which should be used for the local-administrator on this Virtual Machine. For security best practices, use SSH key authentication instead. If provided with disable_password_authentication=true, it will be ignored. Changing this forces a new resource to be created"

  validation {
    condition     = var.admin_password == null ? true : length(var.admin_password) >= 12
    error_message = "Admin password must be at least 12 characters long for security compliance"
  }
}

variable "disable_password_authentication" {
  type        = bool
  default     = true
  description = "Should Password Authentication be disabled on this Linux Virtual Machine? Defaults to true to enforce SSH key-only authentication for better security"
}

variable "caching" {
  type        = string
  default     = "ReadWrite"
  description = "The Type of Caching which should be used for the Internal OS Disk. Possible values are None, ReadOnly and ReadWrite"

  validation {
    condition     = contains(["None", "ReadOnly", "ReadWrite"], var.caching)
    error_message = "Caching must be one of: None, ReadOnly, ReadWrite"
  }
}

variable "storage_account_type" {
  type        = string
  default     = "Premium_LRS"
  description = "The Type of Storage Account which should back this the Internal OS Disk. Possible values are Standard_LRS, StandardSSD_LRS, Premium_LRS, StandardSSD_ZRS and Premium_ZRS. Defaults to Premium_LRS for better performance and security. Changing this forces a new resource to be created"

  validation {
    condition     = contains(["Standard_LRS", "StandardSSD_LRS", "Premium_LRS", "StandardSSD_ZRS", "Premium_ZRS"], var.storage_account_type)
    error_message = "Storage account type must be one of: Standard_LRS, StandardSSD_LRS, Premium_LRS, StandardSSD_ZRS, Premium_ZRS"
  }
}

variable "encryption_at_host_enabled" {
  type        = bool
  default     = true
  description = "Should encryption at host be enabled for the Virtual Machine? Recommended for enhanced data protection at rest"
}

variable "disk_encryption_set_id" {
  type        = string
  default     = null
  description = "The ID of the Disk Encryption Set which should be used to encrypt this OS Disk. When specified, ensures OS disk encryption using customer-managed keys for enhanced security"
}

variable "write_accelerator_enabled" {
  type        = bool
  default     = false
  description = "Should Write Accelerator be Enabled for this OS Disk?"
}

variable "identity" {
  type = object({
    type         = string
    identity_ids = optional(list(string), [])
  })
  default     = null
  description = "Managed identity configuration for the Virtual Machine. Supports SystemAssigned and UserAssigned types. Enables secure authentication without passwords or keys"

  validation {
    condition = var.identity == null || contains(["SystemAssigned", "UserAssigned", "SystemAssigned, UserAssigned"], var.identity.type)
    error_message = "Identity type must be one of: SystemAssigned, UserAssigned, or SystemAssigned, UserAssigned"
  }
}

variable "publisher" {
  type        = string
  default     = null
  description = "Specifies the publisher of the image used to create the virtual machines"

  validation {
    condition     = var.publisher == null || length(var.publisher) > 0
    error_message = "Publisher must not be empty if specified"
  }
}

variable "offer" {
  type        = string
  default     = null
  description = "Specifies the offer of the image used to create the virtual machines"

  validation {
    condition     = var.offer == null || length(var.offer) > 0
    error_message = "Offer must not be empty if specified"
  }
}

variable "sku" {
  type        = string
  default     = null
  description = "Specifies the SKU of the image used to create the virtual machines"

  validation {
    condition     = var.sku == null || length(var.sku) > 0
    error_message = "SKU must not be empty if specified"
  }
}

variable "source_image_reference_version" {
  type        = string
  default     = "latest"
  description = "Specifies the version of the image used to create the virtual machines. Defaults to 'latest' to ensure current security patches"
}

variable "patch_mode" {
  type        = string
  default     = "AutomaticByOS"
  description = "Specifies the mode of in-guest patching to this linux Virtual Machine. Possible values are Manual, AutomaticByOS and AutomaticByPlatform. Defaults to AutomaticByOS for automatic security updates"

  validation {
    condition     = contains(["Manual", "AutomaticByOS", "AutomaticByPlatform"], var.patch_mode)
    error_message = "Patch mode must be one of: Manual, AutomaticByOS, AutomaticByPlatform"
  }
}

variable "username" {
  type        = string
  default     = null
  description = "The Username for which this Public SSH Key should be configured. Changing this forces a new resource to be created."

  validation {
    condition     = var.username == null || can(regex("^[a-zA-Z0-9_-]{1,32}$", var.username))
    error_message = "Username must be 1-32 alphanumeric characters, underscores, and hyphens"
  }
}

variable "public_key" {
  type        = string
  default     = null
  description = "The Public SSH Key which should be used for authentication. Must be at least 2048-bit and in ssh-rsa format. RECOMMENDED: Use SSH keys instead of passwords for enhanced security. Changing this forces a new resource to be created"
}

variable "tags" {
  description = "Tags for all resources as per organizational tagging strategy. Include compliance and cost allocation tags"
  type        = map(string)
  default     = {}
}