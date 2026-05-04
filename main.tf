
locals {
  vnet_name = "${var.vnet_name}-${var.env}"
}

module "my_module" {
  source        = "./modules/vnet"
  vnet_name     = local.vnet_name
  address_space = ["10.0.0.0/8"]
  subnets       = var.subnets
 
}

module "module_my_vm" {
  source                              = "./modules/vm"
  interface_name                      = var.interface_name
  ip_configuration_name               = var.ip_configuration_name
  ip_configuration_address_allocation = var.ip_configuration_address_allocation
  my_vm                               = var.my_vm
  vm_size                             = var.vm_size
  storage_image_reference             = var.storage_image_reference
  storage_os_disk                     = var.storage_os_disk
  ip_configuration_subnet_id          = module.my_module.output_subnets


}


terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "4.71.0"
    }
  }
  #backend "azurerm" {}
}

provider "azurerm" {
  features {}
}
