vm_details = {
  vm1 = {
    subnet_name="dev-frontend"
    resource_group_name="dev-rg1100"
    virtual_network_name="dev-vnet1100"
    vm_name="vm01-frontend"
    vm_size="Standard_D2s_v3"
    admin_username="linuxuser"
    admin_password="Linux@admin"
    location="Central India"
    public_ip_name="frontendvmip"
    nic_name="frontend-nic"
    nic_ip_name="frontendvm_nic_ip_name"
    nsgname="dev-nsg1100"
    nsg_resource_group_name="dev-rg1100"
    os_disk = {
    name                 = "osdisk1"
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
    }

      source_image_reference = {
      publisher = "Canonical"
      offer     = "0001-com-ubuntu-server-jammy"
      sku       = "22_04-lts"
      version   = "latest"
    }
    disable_password_authentication = false
  }
# vm2 = {
#     subnet_name="dev-backend"
#     resource_group_name="dev-rg1100"
#     virtual_network_name="dev-vnet1100"
#     vm_name="vm01-backend"
#     vm_size="Standard_D2s_v3"
#     admin_username="linuxuser"
#     admin_password="Linux@admin"
#     location="Central India"
#     public_ip_name="backendvmip"
#     nic_name="backend-nic"
#     nic_ip_name="backendvm_nic_ip_name"
#     nsgname="dev-nsg1100"
#     nsg_resource_group_name="dev-rg1100"
#     os_disk = {
#     name                 = "osdiskbackendvm"
#     caching              = "ReadWrite"
#     storage_account_type = "Standard_LRS"
#     }

#       source_image_reference = {
#       publisher = "Canonical"
#       offer     = "0001-com-ubuntu-server-jammy"
#       sku       = "22_04-lts"
#       version   = "latest"
#     }
#     disable_password_authentication = false
#   }

}