project             = "myapp"
env                 = "dev"
allowed_source_cidr = "203.0.113.0/24"   # apne office/home ka CIDR
admin_username      = "azureuser"

extra_tags = {
  cost_center = "engineering"
}

resource_groups = {
  app  = { location = "centralindia" }
  data = { location = "centralindia" }
}

vnets = {
  main = { rg_key = "app", address_space = ["10.0.0.0/16"] }
}

subnets = {
  web = { vnet_key = "main", address_prefix = "10.0.1.0/24" }
  app = { vnet_key = "main", address_prefix = "10.0.2.0/24" }
}

nsgs = {
  web = { rg_key = "app", subnet_key = "web", allow_ports = [22, 80, 443] }
  app = { rg_key = "app", subnet_key = "app", allow_ports = [22, 8080] }
}

public_ips = {
  web01 = { rg_key = "app" }
}

vms = {
  web01 = { rg_key = "app", subnet_key = "web", size = "Standard_B2s", public_ip_key = "web01" }
  app01 = { rg_key = "app", subnet_key = "app", size = "Standard_B2s" }
}

key_vaults = {
  main = { rg_key = "data" }
}

secrets = {
  "vm-admin-password" = { vault_key = "main" }
}