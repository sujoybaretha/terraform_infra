resource "azurerm_virtual_network" "vnet {
name                = var.vnet.name
location            = var.location
resource_group_name = var.rg_name
address_space       = var.address_space
}

resource "azurerm_subnet" "subnet" {
name                 = var.subnet_name
resource_group_name  = var.rg_name
virtual_netwotk_name = azurerm_virtual_network.vnet.name
address_prefixes     = [var.subnet_prefix]
}

output  "subnet_id" {
value                = azurerm_subnet.subnet.id
}

