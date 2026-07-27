resource "azurerm_public_ip" "pips"{
    for_each = var.pipvars
 name=each.value.name 
  resource_group_name =each.value.resource_group_name
  location = each.value.location
  allocation_method=each.value.allocation_method
}
output "printips"{
    description = "Getting IP address"
    value = {for key,value in azurerm_public_ip.pips:key=>value.ip_address}
}
