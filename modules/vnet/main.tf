resource "azurerm_resource_group" "rg_sharat" {
  name = "sharatrg"
  location = "centralIndia"
}



resource "azurerm_virtual_network" "vnet" {
  name                = var.vnet_name
  location            = resource.azurerm_resource_group.rg_sharat.location
  resource_group_name = resource.azurerm_resource_group.rg_sharat.name
  address_space       = var.address_space


}

resource "azurerm_subnet" "my_subnets" {
  for_each             = var.subnets
  name                 = each.key
  resource_group_name  = resource.azurerm_resource_group.rg_sharat.name
  virtual_network_name = azurerm_virtual_network.vnet.name
  address_prefixes     = each.value

}
