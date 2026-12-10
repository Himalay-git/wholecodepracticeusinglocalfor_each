data "azurerm_client_config" "current" {}

locals {
  prefix = "${var.project}-${var.env}"

  common_tags = merge(
    {
      project     = var.project
      environment = var.env
      managed_by  = "terraform"
    },
    var.extra_tags
  )

  # Secret ki value yahan banti hai (variable se), tfvars mein nahi likhte
  secret_values = {
    "vm-admin-password" = var.admin_password
  }
}

module "rg" {
  source          = "../../modules/resource_group"
  name_prefix     = local.prefix
  resource_groups = var.resource_groups
  tags            = local.common_tags
}

module "vnet" {
  source          = "../../modules/vnet"
  name_prefix     = local.prefix
  resource_groups = module.rg.resource_groups
  vnets           = var.vnets
  tags            = local.common_tags
}

module "subnet" {
  source      = "../../modules/subnet"
  name_prefix = local.prefix
  vnets       = module.vnet.vnets
  subnets     = var.subnets
}

module "nsg" {
  source          = "../../modules/nsg"
  name_prefix     = local.prefix
  resource_groups = module.rg.resource_groups
  subnet_ids      = module.subnet.ids
  nsgs            = var.nsgs
  source_cidr     = var.allowed_source_cidr
  tags            = local.common_tags
}

module "public_ip" {
  source          = "../../modules/public_ip"
  name_prefix     = local.prefix
  resource_groups = module.rg.resource_groups
  public_ips      = var.public_ips
  tags            = local.common_tags
}

module "vm" {
  source          = "../../modules/vm"
  name_prefix     = local.prefix
  resource_groups = module.rg.resource_groups
  subnet_ids      = module.subnet.ids
  public_ip_ids   = module.public_ip.ids
  vms             = var.vms
  admin_username  = var.admin_username
  admin_password  = var.admin_password
  tags            = local.common_tags
}

module "key_vault" {
  source          = "../../modules/key_vault"
  name_prefix     = local.prefix
  resource_groups = module.rg.resource_groups
  tenant_id       = data.azurerm_client_config.current.tenant_id
  object_id       = data.azurerm_client_config.current.object_id
  key_vaults      = var.key_vaults
  secrets         = var.secrets
  secret_values   = local.secret_values
  tags            = local.common_tags
}