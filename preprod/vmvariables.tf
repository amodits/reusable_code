variable "vm_details" {
    type =map(object({
        vm_name=string
        resource_group_name=string
        location=string
        subnet_name=string
        public_ip_name=string
        virtual_network_name=string
        nic_name=string
        nic_ip_name=string
        vm_size=string
        admin_username=string
        admin_password=string
        nsgname=string
        nsg_resource_group_name=string

       os_disk = object({
      name                 = string
      caching              = string
      storage_account_type = string
    })

    source_image_reference = object({
      publisher = string
      offer     = string
      sku       = string
      version   = string

    })
    disable_password_authentication = bool
    }))
  
}



# variable "vm_details" {
#     type = map(object({
#         vm_name=string
#         resource_group_name=string
#         location=string
#         subnet_name=string
#         public_ip_name=string
#         virtual_network_name=string
#         nic_name=string
#         nic_ip_name=string
#         vm_size=string
#         admin_username=string
#         admin_password=string
#         nsgname=string
#         nsg_resource_group_name=string

#        os_disk = object({
#       name                 = string
#       caching              = string
#       storage_account_type = string
#     })

#     source_image_reference = object({
#       publisher = string
#       offer     = string
#       sku       = string
#       version   = string

#     })
#     disable_password_authentication = bool
#     }))
  
# }