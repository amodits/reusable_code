##Using module to creating resource group
module "rg_module" {
  source = "../modules/rg_group"
  rgvars=var.rgvars
}
##Using module to create virtual network
module "vnet_module" {
 source = "../modules/vnet"
 vnetvars = var.vnetvars
 depends_on = [ module.rg_module ]
}   
###Creating subnet using module
module "subnet_module" {
    source = "../modules/subnet"
    subnetvars = var.subnetvars
  depends_on = [ module.vnet_module ]
}
# #Creating public IP 
# module "pip_module" {
#   source = "../modules/public_ip"
#   pipvars = var.pipvars
#   depends_on = [ module.rg_module ]
# }
###Creating nsg usig module.action 
module "nsg_module" {
  source = "../modules/nsg"
  nsgvar = var.nsgvar
  depends_on = [ module.rg_module ]
}
###Creating NSG rules using module
module "nsgrules" {
  source       = "../modules/nsgrules"
  for_each     = var.nsgrules_vars
  nsgrules_var = each.value
  allowed_ports = var.allowed_ports
  depends_on   = [module.nsg_module]
}
###Creating Linux virtual machine
module "vm_module" {
  source = "../modules/vm"
  vm_details = var.vm_details
  # depends_on = [ module.subnet_module,module.nsg_module,module.nsgrules,module.pip_module]
  depends_on = [ module.subnet_module,module.nsg_module,module.nsgrules]
}