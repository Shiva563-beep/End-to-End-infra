module "resource_group" {
    source = "../../modules/azurerm_rgs"
    rgs = var.rgs
}


module "storage_account" {
    depends_on = [ module.resource_group ]
    source = "../../modules/azurerm_stgs"
    stgs = var.stgs
}


module "virtual_network" {
    depends_on = [module.resource_group, module.storage_account]
    source = "../../modules/azurerm_vnets"
    vnets = var.vnets
}


module "subnets" {
    depends_on = [module.virtual_network]
    source = "../../modules/azurerm_subnets"
    subnets = var.subnets
}

module "network_interface" {
    depends_on = [module.subnets]
    source = "../../modules/azurerm_network_interface"
    nics = var.nics
    subnet_ids = module.subnets.subnet_ids
    pip_ids     = module.public_ip.pip_ids  # Here output block connects 
}


module "public_ip" {
    depends_on = [ module.resource_group ]
    source = "../../modules/azurerm_public_ip"
    pips = var.pips
}


module "network_security_group" {
    depends_on = [module.subnets , module.network_interface]
    source = "../../modules/azurerm_network_security_group"
    nsgs = var.nsgs
}


module "network_security_group_association" {
    depends_on = [module.network_security_group]
    source = "../../modules/azurerm_subnet_network_security_group_association"
    nsgs = var.nsgs
    subnet_ids = module.subnets.subnet_ids
    nsg_ids    = module.network_security_group.nsg_ids
}

module "key_vault" {
    depends_on = [ module.resource_group ]
    source = "../../modules/azurerm_key_vault"
    key_vault = var.key_vault
}


module "access_policy" {
  source = "../../modules/azurerm_key_vault_access_policy"
  depends_on = [ module.key_vault ]
  access_policies = var.access_policies

  #  Key Vault module output will pass here
  key_vault_ids = module.key_vault.key_vault_ids
}

module "secrets" {
    source = "../../modules/azurerm_key_vault_secret"
     depends_on = [ module.key_vault , module.access_policy]
    secrets = var.secrets
    key_vault_ids  = module.key_vault.key_vault_ids
}


module "virtual_machine" {
    depends_on = [module.resource_group, module.secrets]
    source = "../../modules/azurerm_virtual_machine"
    vms = var.vms
      #  NIC mapping (NIC module se aayega)
  nic_ids = module.network_interface.nic_ids

  #  Key Vault mapping
  key_vault_ids = module.key_vault.key_vault_ids
}



module "bastion_host" {
  depends_on = [module.virtual_machine]
  source     = "../../modules/azurerm_bastion_host"

  bastions   = var.bastions
  subnet_ids = module.subnets.subnet_ids
  pip_ids    = module.public_ip.pip_ids
}


module "log_analytics_workspace" {
    depends_on = [ module.resource_group ]
    source = "../../modules/azurerm_log_analytics_workspace"
    log_analytics_workspaces = var.log_analytics_workspaces
}

locals {
  resource_ids = merge(
    module.key_vault.key_vault_ids,
    module.network_security_group.nsg_ids
    
  )
}

module "diagnostic-setting" {
  source = "../../modules/azurerm_monitor_diagnostic_setting"

  depends_on = [
    module.resource_group,
    module.key_vault,
    module.network_security_group_association,
    module.log_analytics_workspace
  ]

  diagnostic_settings        = var.diagnostic_settings
  resource_ids               = local.resource_ids
  log_analytics_workspace_id = module.log_analytics_workspace.workspace_id["log_aws1"]
}

module "recovery_services_vault" {
    depends_on = [ module.resource_group ]
    source = "../../modules/azurerm_recovery_services_vault"
    recovery_vaults = var.recovery_vaults
}

module "backup_policy_vm" {
    depends_on = [ module.resource_group, module.recovery_services_vault ]
    source = "../../modules/azurerm_backup_policy_vm"
    backup_policies = var.backup_policies
    vault_names     = module.recovery_services_vault.vault_names 
}


module "backup_protected_vm" {
  source = "../../modules/azurerm_backup_protected_vm"

  depends_on = [
    module.virtual_machine,
    module.recovery_services_vault,
    module.backup_policy_vm
  ]

  vms                 = var.vms
  resource_group_name = "devrg02"

  vault_name = module.recovery_services_vault.vault_names["vault1"]

  vm_ids    = module.virtual_machine.vm_ids
  policy_id = module.backup_policy_vm.policy_ids["policy1"]
}


module "firewall" {
    depends_on = [module.subnets, module.public_ip]
    source = "../../modules/azurerm_firewall"
    firewalls = var.firewalls
    subnet_ids = module.subnets.subnet_ids
    pip_ids    = module.public_ip.pip_ids
}

module "route_table" {   # 🔥 FIXED NAME
  depends_on = [module.firewall]
  source     = "../../modules/azurerm_route_table"

  route_tables = var.route_tables
}

module "route" {
  source = "../../modules/azurerm_route"

  depends_on = [module.route_table, module.firewall]

  routes                = var.routes
  route_table_names     = module.route_table.route_table_names
  firewall_private_ips  = module.firewall.firewall_private_ips
}

module "route_table_association" {
  source = "../../modules/azurerm_route_table_association"

  depends_on = [module.route_table]

  route_table_association = var.route_table_association
  subnet_ids              = module.subnets.subnet_ids
  route_table_ids         = module.route_table.route_table_ids
}



module "application_gateway" {
  source = "../../modules/azurerm_application_gateway"

  depends_on = [module.subnets, module.public_ip]

  app_gateways = var.app_gateways
  subnet_ids   = module.subnets.subnet_ids
  pip_ids      = module.public_ip.pip_ids
  backend_ips = module.network_interface.nic_private_ips
}


module "vmss" {
  source = "../../modules/azurerm_vmss"
  depends_on = [module.application_gateway]
  vmss = var.vmss
  subnet_ids = module.subnets.subnet_ids
  appgw_backend_pool_ids = module.application_gateway.backend_pool_ids
}

module "vm_extension" {
  source = "../../modules/azurerm_vm_extension"
  depends_on = [module.virtual_machine]
  vm_extensions = var.vm_extensions
  vm_ids        = module.virtual_machine.vm_ids
}