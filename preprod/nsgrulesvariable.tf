##NSG rules variable declaration
variable "nsgrules_vars" {
  type = map(object({


    resource_group_name         = string
    network_security_group_name = string
    priority                    = number
    direction                   = string
    access                      = string
    protocol                    = string
    source_port_range           = string
    destination_port_range      = any
    source_address_prefix       = string
    destination_address_prefix  = string

  }))
}
variable "allowed_ports" {
 type = list(string)
 # default = [22, 80, 443] # SSH, HTTP, HTTPS
}
