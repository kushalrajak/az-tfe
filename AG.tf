resource "azurerm_public_ip" "ag_pip" {
  name                = "ag_pip"
  resource_group_name = var.rg-name
  location            = var.rg-loc
  allocation_method   = "Static"
  sku                 = "Standard"
}

resource "azurerm_subnet" "ag-subnet" {
  name                 = "ag-subnet"
  resource_group_name  = var.rg-name
  virtual_network_name = azurerm_virtual_network.dcvm-vnet.name
  address_prefixes     = ["10.0.1.0/24"]
}

resource "azurerm_application_gateway" "azure_ag" {
  name                = "azure_ag"
  resource_group_name = var.rg-name
  location            = var.rg-loc

  sku {
    name     = "Basic"
    tier     = "Basic"
    capacity = 1
  }
  
  gateway_ip_configuration {
    name      = "ag-gateway-ip-configuration"
    subnet_id = azurerm_subnet.ag-subnet.id
  }
    frontend_ip_configuration {
    name                 = "feip"
    public_ip_address_id = azurerm_public_ip.ag_pip.id
  }
}
