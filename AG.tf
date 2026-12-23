/*resource "azurerm_public_ip" "ag_pip" {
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
  address_prefixes     = ["10.0.2.0/24"]
}

resource "azurerm_application_gateway" "azure_ag" {
  name                = "azure_ag"
  resource_group_name = var.rg-name
  location            = var.rg-loc

  sku {
    name     = "Standard_Small"
    tier     = "Basic"
    capacity = 1
  }
  frontend_port {
    name = "feport"
    port = 443
  }
  gateway_ip_configuration {
    name      = "ag-gateway-ip-configuration"
    subnet_id = azurerm_subnet.ag-subnet.id
  }
    frontend_ip_configuration {
    name                 = "feip"
    public_ip_address_id = azurerm_public_ip.ag_pip.id
  }
  backend_address_pool {
    name = "beap"
  }
  backend_http_settings {
    name                  = "HTTP_Setting"
    cookie_based_affinity = "Disabled"
    path                  = "/path1/"
    port                  = 80
    protocol              = "Http"
    request_timeout       = 60
  }
    http_listener {
    name                           = "http_listener"
    frontend_ip_configuration_name = "feip"
    frontend_port_name             = "feport"
    protocol                       = "Https"
  }
    request_routing_rule {
    name                       = "rqrt"
    priority                   = 9
    rule_type                  = "Basic"
    http_listener_name         = "http_listener"
    backend_address_pool_name  = "beap"
    backend_http_settings_name = "HTTP_Setting"
  }
  
}
*/
