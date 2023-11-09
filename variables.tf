# ============ Subnet


variable "subnets" {
  type = map(list(string))
  default = {
    "subnet1" = ["10.0.1.0/24"],
    "subnet2" = ["10.0.2.0/24"],
    "subnet3" = ["10.0.3.0/24"]
  }

}


# ============ Virtual machine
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

variable "new_ip_configuration_subnet_id" {
  type    = string
  default = "subnet1"



}


variable "ip_configuration_subnet_id" {
  type    = string
  default = "subnet1"


}

variable "vnet_name" {
  default = "bhaskar"
}
variable "env" {
  default = "dev"
}