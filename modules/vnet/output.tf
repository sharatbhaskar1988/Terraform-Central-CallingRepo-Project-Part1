output "output_subnets" {
  value = azurerm_subnet.my_subnets["subnet2"].id

}