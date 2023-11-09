variable "address_space" {
  type    = list(string)
  default = ["10.0.0.0/16"]

}

# variable "subnets" {
#   type    = list(string)
#   default = ["10.0.1.0/24", "10.0.2.0/24", "10.0.3.0/24"]

# }





variable "subnets" {
  type = map(list(string))
  # default = {
  #   "subnet1" = ["10.0.1.0/24"],
  #   "subnet2" = ["10.0.2.0/24"],
  #   "subnet3" = ["10.0.3.0/24"]
  # }

}

variable "vnet_name" {
  type    = string
  default = "my-vnet"


}
