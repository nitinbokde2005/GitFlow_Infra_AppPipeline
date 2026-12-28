rg = {

  rg1 = {
    name     = "prod-rg"
    location = "southeastasia"
  }
}

vnet = {
  vnet1 = {

    name                = "prod-vnet"
    location            = "southeastasia"
    resource_group_name = "prod-rg"
    address_space       = ["10.123.0.0/16"]

  }
}

subnet = {
  subnet1 = {
    name                 = "prod-subnet"
    resource_group_name  = "prod-rg"
    virtual_network_name = "prod-vnet"
    address_prefixes     = ["10.123.1.0/24"]

  }
}

nic = {
  nic1 = {
    name                 = "prod-nic"
    location             = "southeastasia"
    resource_group_name  = "prod-rg"
    virtual_network_name = "prod-vnet"
    subnet_name          = "prod-subnet"


    ip_configuration = {
      name                          = "internal"
      private_ip_address_allocation = "Dynamic"
    }
    public_ip_name = "prod-publicip"
  }
}

publicip = {
  publicip1 = {
    name                = "prod-publicip"
    location            = "southeastasia"
    resource_group_name = "prod-rg"
    allocation_method   = "Static"
    sku                 = "Standard"
  }
}

nsg = {
  nsg1 = {
    name                = "prod-nsg"
    location            = "southeastasia"
    resource_group_name = "prod-rg"
    nic_name            = "prod-nic"
    security_rules = [
      {
        name                       = "Allow-SSH"
        priority                   = 100
        direction                  = "Inbound"
        access                     = "Allow"
        protocol                   = "Tcp"
        source_port_range          = "*"
        destination_port_range     = "22"
        source_address_prefix      = "152.59.143.252/32"
        destination_address_prefix = "*"
      },
      {
        name                       = "Allow-HTTP"
        priority                   = 110
        direction                  = "Inbound"
        access                     = "Allow"
        protocol                   = "Tcp"
        source_port_range          = "*"
        destination_port_range     = "80"
        source_address_prefix      = "*"
        destination_address_prefix = "*"
      },
     {
        name                       = "Allow-HTTPS"
        priority                   = 111
        direction                  = "Inbound"
        access                     = "Allow"
        protocol                   = "Tcp"
        source_port_range          = "*"
        destination_port_range     = "443"
        source_address_prefix      = "*"
        destination_address_prefix = "*"
      }
    ]
  }
}

VM = {
  VM1 = {

    name                = "prod-VM"
    location            = "southeastasia"
    resource_group_name = "prod-rg"
    nic_name            = "prod-nic"
    vm_size             = "Standard_D2as_v4"

    storage_image_reference = {
      publisher = "Canonical"
      offer     = "ubuntu-24_04-lts"
      sku       = "server"
      version   = "latest"
    }
    storage_os_disk = {
      name              = "myosdisk1"
      caching           = "ReadWrite"
      create_option     = "FromImage"
      managed_disk_type = "Standard_LRS"

    }

    os_profile = {
      computer_name  = "hostname"
      admin_username = "testadmin"
      admin_password = "Password1234!"

    }

    os_profile_linux_config = {
      name = false
    }



  }
}
