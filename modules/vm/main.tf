resource "azurerm_resource_group" "rg_sharat" {
  name = "sharatrg"
  location = "centralIndia"
}


#resource "azurerm_network_interface" "main" {
 # name                = var.interface_name
 # location            = resource.azurerm_resource_group.rg_hamid.location
  #resource_group_name = resource.azurerm_resource_group.rg_hamid.name

  #ip_configuration {
   # name                          = var.ip_configuration_name
   # subnet_id                     = var.ip_configuration_subnet_id
   # private_ip_address_allocation = var.ip_configuration_address_allocation
  #}
#}



#resource "azurerm_virtual_machine" "vm" {
#  name                  = var.my_vm
 # location              = resource.azurerm_resource_group.rg_hamid.location
  #resource_group_name   = resource.azurerm_resource_group.rg_hamid.name
  #network_interface_ids = [azurerm_network_interface.main.id]
  #vm_size               = var.vm_size

  # Uncomment this line to delete the OS disk automatically when deleting the VM
  #delete_os_disk_on_termination = true

  # Uncomment this line to delete the data disks automatically when deleting the VM
  #delete_data_disks_on_termination = true

  #storage_image_reference {
   # publisher = var.storage_image_reference["publisher"]
    #offer     = var.storage_image_reference["offer"]
    #sku       = var.storage_image_reference["sku"]
    #version   = var.storage_image_reference["version"]
  #}
  #vstorage_os_disk {
   # name              = var.storage_os_disk["name"]
   # caching           = var.storage_os_disk["caching"]
    #create_option     = var.storage_os_disk["create_option"]
    #managed_disk_type = var.storage_os_disk["managed_disk_type"]
  #}
  #os_profile {
   # computer_name  = "hostname"
    #admin_username = "testadmin"
    #admin_password = "Password1234!"
  #}
  #os_profile_linux_config {
   # disable_password_authentication = false
  #}
  #tags = {
   # environment = "staging"
  #}
#}


