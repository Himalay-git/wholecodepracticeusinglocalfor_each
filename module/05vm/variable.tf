# variables.tf
variable "name_prefix"    { type = string }
variable "admin_username" { type = string }
variable "tags"           { type = map(string) }
variable "subnet_ids"     { type = map(string) }
variable "public_ip_ids"  { type = map(string) }

variable "admin_password" {
  type      = string
  sensitive = true
}

variable "resource_groups" {
  type = map(object({
    name     = string
    location = string
  }))
}

variable "vms" {
  type = map(object({
    rg_key        = string
    subnet_key    = string
    size          = string
    public_ip_key = optional(string)   # nahi diya to public IP nahi lagega
  }))
}