##creating network security rules for modular usase.
resource "azurerm_network_security_rule" "allow-ssh"{
  for_each = toset(var.allowed_ports)
  name="allow-port-${each.value}"
  resource_group_name = var.nsgrules_var.resource_group_name
  network_security_group_name = var.nsgrules_var.network_security_group_name
  priority = 100 + each.value
  direction = var.nsgrules_var.direction
  access = var.nsgrules_var.access
  protocol = var.nsgrules_var.protocol
  source_port_range=var.nsgrules_var.source_port_range
  destination_port_range = each.value
  source_address_prefix = var.nsgrules_var.source_address_prefix
  destination_address_prefix =var.nsgrules_var.destination_address_prefix
}

