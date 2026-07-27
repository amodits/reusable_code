###NSG rules values assignment 
nsgrules_vars = {
  nsgfront_end = {
    name                        = "dev-fronent-nsg-rules"
    resource_group_name         = "dev-rg1100"
    network_security_group_name = "dev-nsg1100"
    priority                    = 100
    direction                   = "Inbound"
    access                      = "Allow"
    protocol                    = "Tcp"
    source_port_range           = "*"
    destination_port_range      = "22"
    source_address_prefix       = "*"
    destination_address_prefix  = "*"

  }

}
allowed_ports = [ 22,]