variable "name_prefix"  { type = string }
variable "source_cidr"  { type = string }
variable "tags"         { type = map(string) }
variable "subnet_ids"   { type = map(string) }

variable "resource_groups" {
  type = map(object({
    name     = string
    location = string
  }))
}

variable "nsgs" {
  type = map(object({
    rg_key      = string
    subnet_key  = string
    allow_ports = list(number)
  }))
}