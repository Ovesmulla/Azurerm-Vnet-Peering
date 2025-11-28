resource_group = {
  rg1 = {
    name     = "rg-vnetpeering-001"
    location = "north europe"
  }
}

vnet = {
  v1 = {
    name                = "vnet01-a"
    location            = "northeurope"
    resource_group_name = "rg-vnetpeering-001"
    address_space       = ["10.0.0.0/16"]
    subnets = {
      subnet1 = {
        name             = "subent001"
        address_prefixes = ["10.0.10.0/24"]
      }
    }
  }
  v2 = {
    name                = "vnet01-b"
    location            = "northeurope"
    resource_group_name = "rg-vnetpeering-001"
    address_space       = ["10.1.0.0/16"]
    subnets = {
      subnet2 = {
        name             = "subent001"
        address_prefixes = ["10.1.20.0/24"]
      }
    }
  }
}

vnetperring = {
  vnetpeering1 = {
    name                         = "perring"
    resource_group_name          = "rg-vnetpeering-001"
    virtual_network_name         = "vnet01-a"
    remote_vnetname              = "vnet01-b"
    allow_virtual_network_access = true
    allow_forwarded_traffic      = false
    allow_gateway_transit        = false
    use_remote_gateways          = false

  }
  vnetpeering2 = {
    name                         = "btoa"
    resource_group_name          = "rg-vnetpeering-001"
    virtual_network_name         = "vnet01-b"
    remote_vnetname              = "vnet01-a"
    allow_virtual_network_access = true
    allow_forwarded_traffic      = false
    allow_gateway_transit        = false
    use_remote_gateways          = false

  }
}
