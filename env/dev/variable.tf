variable "project"             { type = string }
variable "env"                 { type = string }
variable "allowed_source_cidr" { type = string }
variable "admin_username"      { type = string }

variable "admin_password" {
  type      = string
  sensitive = true
}

variable "extra_tags" {
  type    = map(string)
  default = {}
}

variable "resource_groups" {
  type = map(object({
    location = string
  }))
}

variable "vnets" {
  type = map(object({
    rg_key        = string
    address_space = list(string)
  }))
}

variable "subnets" {
  type = map(object({
    vnet_key       = string
    address_prefix = string
  }))
}

variable "nsgs" {
  type = map(object({
    rg_key      = string
    subnet_key  = string
    allow_ports = list(number)
  }))
}

variable "public_ips" {
  type = map(object({
    rg_key = string
  }))
}

variable "vms" {
  type = map(object({
    rg_key        = string
    subnet_key    = string
    size          = string
    public_ip_key = optional(string)
  }))
}

variable "key_vaults" {
  type = map(object({
    rg_key = string
  }))
}

variable "secrets" {
  type = map(object({
    vault_key = string
  }))
}