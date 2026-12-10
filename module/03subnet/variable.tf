variable "name_prefix" { type = string }

variable "vnets" {
  type = map(object({
    id      = string
    name    = string
    rg_name = string
  }))
}

variable "subnets" {
  type = map(object({
    vnet_key       = string
    address_prefix = string
  }))
}