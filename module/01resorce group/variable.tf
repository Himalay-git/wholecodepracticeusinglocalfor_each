variable "name_prefix" { type = string }
variable "tags"        { type = map(string) }

variable "resource_groups" {
  type = map(object({
    location = string
  }))
}