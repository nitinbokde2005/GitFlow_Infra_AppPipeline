variable "rg" {
  type = map(object({
    name     = string
    location = string
  }))
}

variable "vnet" {

  type = map(object({
    name                = string
    location            = string
    resource_group_name = string
    address_space       = list(string)

  }))

}

variable "subnet" {

  type = map(object({
    name                 = string
    resource_group_name  = string
    virtual_network_name = string
    address_prefixes     = list(string)
  }))

}

variable "nic" {

  type = map(object({
    name                 = string
    location             = string
    resource_group_name  = string
    virtual_network_name = string
    subnet_name          = string

    ip_configuration = object({
      name                          = string
      private_ip_address_allocation = string
    })
    public_ip_name = string
  }))
}

variable "publicip" {

  type = map(object({
    name                = string
    location            = string
    resource_group_name = string
    allocation_method   = string
    sku                 = string
  }))
}

variable "nsg" {

  type = map(object({
    name                = string
    location            = string
    resource_group_name = string
    nic_name            = string
    security_rules = list(object({
      name                       = string
      priority                   = number
      direction                  = string
      access                     = string
      protocol                   = string
      source_port_range          = string
      destination_port_range     = string
      source_address_prefix      = string
      destination_address_prefix = string
    }))
  }))
}

variable "VM" {

  type = map(object({
    name                = string
    location            = string
    resource_group_name = string
    nic_name            = string
    vm_size             = string

    storage_image_reference = object({
      publisher = string
      offer     = string
      sku       = string
      version   = string
    })
    storage_os_disk = object({
      name              = string
      caching           = string
      create_option     = string
      managed_disk_type = string

    })

    os_profile = object({
      computer_name  = string
      admin_username = string
      admin_password = string

    })

    os_profile_linux_config = object({
      name = bool
    })



  }))


}