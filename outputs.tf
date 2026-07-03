output "vm_ext_id" {
  description = "Created VM external ID."
  value       = nutanix_virtual_machine_v2.vm.id
}

output "vm_name" {
  description = "Created VM name."
  value       = nutanix_virtual_machine_v2.vm.name
}
