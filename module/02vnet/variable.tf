variable "name_prefix" { type = string }
variable "tags"        { type = map(string) }

variable "resource_groups" {
  type = map(object({
    name     = string
    location = string
  }))
}

variable "vnets" {
  type = map(object({
    rg_key        = string
    address_space = list(string)
  }))
}