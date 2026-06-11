output "linux_virtual_machine_name" {
  value       = azurerm_linux_virtual_machine.linux_virtual_machine.name
  description = "The name of the Linux Virtual Machine"
}

output "linux_virtual_machine_id" {
  value       = azurerm_linux_virtual_machine.linux_virtual_machine.id
  description = "The ID of the linux Virtual Machine"
}

output "virtual_machine_id" {
  value       = azurerm_linux_virtual_machine.linux_virtual_machine.virtual_machine_id
  description = "A 128-bit identifier which uniquely identifies this Virtual Machine"
}