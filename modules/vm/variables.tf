variable "interface_name" {
  type    = string
  default = "my-vm"

}

variable "ip_configuration_name" {
  type    = string
  default = "testconfiguration1"

}

variable "ip_configuration_address_allocation" {
  type    = string
  default = "Dynamic"

}

variable "ip_configuration_subnet_id" {
  type = string
  # default = "subnet1"


}

variable "my_vm" {

  type    = string
  default = "my_vm"

}

variable "vm_size" {
  type    = string
  default = "Standard_DS1_v2"

}

variable "storage_image_reference" {
  type = map(string)
  default = {
    publisher = "Canonical"
    offer     = "0001-com-ubuntu-server-jammy"
    sku       = "22_04-lts"
    version   = "latest"
  }

}

variable "storage_os_disk" {
  type = map(string)
  default = {
    name              = "myosdisk1"
    caching           = "ReadWrite"
    create_option     = "FromImage"
    managed_disk_type = "Standard_LRS"
  }

}

