# variables.tf
variable "name_prefix" { type = string }
variable "tenant_id"   { type = string }
variable "object_id"   { type = string }
variable "tags"        { type = map(string) }

variable "resource_groups" {
  type = map(object({
    name     = string
    location = string
  }))
}

variable "key_vaults" {
  type = map(object({
    rg_key = string
  }))
}

# Secret ka naam + kis vault mein jayega (non-sensitive)
variable "secrets" {
  type = map(object({
    vault_key = string
  }))
}

# Secret ki asli value alag (sensitive) map mein
variable "secret_values" {
  type      = map(string)
  sensitive = true
}