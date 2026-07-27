
###Creating network interface
resource "azurerm_network_interface" "nics"{
 for_each = var.vm_details
 name=each.value.nic_name
 resource_group_name = each.value.resource_group_name
 location = each.value.location
 ip_configuration {
   
   name=var.vm_details.vm1.nic_ip_name
   subnet_id = data.azurerm_subnet.subnet_id[each.key].id
   #public_ip_address_id = data.azurerm_public_ip.public_ip[each.key].id
   private_ip_address_allocation = "Dynamic"
 }
}
##Creating vm
resource "azurerm_linux_virtual_machine" "vms" {
 for_each = var.vm_details
 name = each.value.vm_name
 size=each.value.vm_size
 location = each.value.location
 resource_group_name=each.value.resource_group_name
 admin_username=each.value.admin_username
 admin_password=each.value.admin_password
 network_interface_ids=[azurerm_network_interface.nics[each.key].id,]
    os_disk {
    name                 = each.value.os_disk.name 
    caching              = each.value.os_disk.caching
    storage_account_type = each.value.os_disk.storage_account_type
    }
     source_image_reference {
    publisher = each.value.source_image_reference.publisher
    offer     = each.value.source_image_reference.offer
    sku       = each.value.source_image_reference.sku
    version   = each.value.source_image_reference.version
  }
 disable_password_authentication=each.value.disable_password_authentication

}
  resource "azurerm_network_interface_security_group_association" "nic_nsg" {
    for_each = var.vm_details
  network_interface_id      = data.azurerm_network_interface.nics[each.key].id 
  network_security_group_id = data.azurerm_network_security_group.nsg[each.key].id 
}