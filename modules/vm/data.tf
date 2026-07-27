data "azurerm_subnet" "subnet_id"{
    for_each = var.vm_details
  name = each.value.subnet_name
  resource_group_name = each.value.resource_group_name
  virtual_network_name = each.value.virtual_network_name  
}
# data "azurerm_public_ip" "public_ip"{
#   for_each = var.vm_details
#   name=each.value.public_ip_name
#   resource_group_name = each.value.resource_group_name
# }
data "azurerm_network_security_group" "nsg"{
  for_each = var.vm_details
  name=each.value.nsgname
  resource_group_name=each.value.nsg_resource_group_name

}
data "azurerm_network_interface" "nics"{
  for_each = var.vm_details
  name=each.value.nic_name
  resource_group_name = each.value.resource_group_name
  depends_on = [ azurerm_linux_virtual_machine.vms ]
}