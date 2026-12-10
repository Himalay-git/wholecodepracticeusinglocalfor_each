output "vm_private_ips" {
  value = module.vm.private_ips
}

output "key_vault_uris" {
  value = module.key_vault.uris
}