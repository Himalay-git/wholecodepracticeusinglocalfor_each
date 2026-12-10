variable "name_prefix" { type = string }
variable "tags"        { type = map(string) }

variable "resource_groups" {
  type = map(object({
    name     = string
    location = string
  }))
}

variable "public_ips" {
  type = map(object({
    rg_key = string
  }))
}