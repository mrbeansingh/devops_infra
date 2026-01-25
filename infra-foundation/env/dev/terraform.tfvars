rg = {
  rg1 = {
    name     = "dev-rg1"
    location = "centralindia"
    tags = {
      env = "dev"

    }

  }
  rg2 = {
    name     = "dev-rg2"
    location = "centralindia"
    tags = {
      env = "dev"

    }

  }

}

azure_storage_account = {
  "stg" = {
    storage_account_name     = "infrstorageabhay"
    resource_group_name      = "dev-rg1"
    location                 = "centralindia"
    account_tier             = "Standard"
    account_replication_type = "GRS"
    # account_kind             = "StorageV2"

  }
}

bastion = {
  "bastion1" = {
    bastion_name          = "dev_bastion"
    location              = "centralindia"
    resource_group_name   = "dev-rg1"
    ip_configuration_name = "dev-ipconfig"
    virtual_network_name  = "dev-vnet1"
    pip_name              = "bastion_pip"
    subnet_name           = "AzureBastionSubnet"

  }
}


azure_key_vault = {
  "keys" = {
    key_vault_name             = "dev-keyvault-dev-abhay"
    location                   = "centralindia"
    resource_group_name        = "dev-rg1"
    sku_name                   = "standard"
    soft_delete_retention_days = 7

  }
}

key_secrets = {
  "vm_username" = {
    secret_name         = "vmuser"
    key_value           = "azureadmin"
    key_vault_name      = "dev-keyvault-dev-abhay"
    resource_group_name = "dev-rg1"

  }
  "vm_pass" = {
    secret_name         = "vmpassword"
    key_value           = "Vm@Admin123!"
    key_vault_name      = "dev-keyvault-dev-abhay"
    resource_group_name = "dev-rg1"

  }

  "sql_username" = {
    secret_name         = "sql-db-username"
    key_value           = "sqladmin"
    key_vault_name      = "dev-keyvault-dev-abhay"
    resource_group_name = "dev-rg1"

  }
  "sql_pass" = {
    secret_name         = "sql-db-password"
    key_value           = "Sql@Admin2024!"
    key_vault_name      = "dev-keyvault-dev-abhay"
    resource_group_name = "dev-rg1"

  }
}

azure_lb = {
  "lb1" = {
    lb_name               = "azure_lb_name"
    location              = "centralindia"
    resource_group_name   = "dev-rg1"
    fip_name              = "dev_fip"
    backend_pool_name     = "dev-backend"
    lb_rule_name          = "dev_lb_rule"
    protocol              = "Tcp"
    frontend_port         = "80"
    backend_port          = "80"
    lb_prob_name          = "lb_prob"
    port                  = "80"
    ip_configuration_name = "lb_ip_config"
    nic_name              = "nic_lb"
    lb_pip_name           = "lb_pip"

  }
}
nic = {
  "nic1" = {
    nic_name_lb                   = "nic_lb"
    location                      = "centralindia"
    resource_group_name           = "dev-rg1"
    private_ip_address_allocation = "Dynamic"
    ip_configuration_name         = "lb_ip_config"
    subnet_name                   = "subnet-1"
    virtual_network_name          = "dev-vnet1"

  }
  "nic2" = {
    nic_name_lb                   = "vm_nic"
    location                      = "centralindia"
    resource_group_name           = "dev-rg1"
    private_ip_address_allocation = "Dynamic"
    ip_configuration_name         = "lb_ip_config"
    subnet_name                   = "subnet-3"
    virtual_network_name          = "dev-vnet1"

  }
}

nsg = {
  "nsg1" = {
    nsg_name            = "dev_nsg"
    location            = "centralindia"
    resource_group_name = "dev-rg1"
    security_rule_name  = "dev_nsg_sec"
    tags = {
      env = "dev"
    }

  }
}

azure_pip_vm = {
  "pip_bastion" = {
    pip_name            = "bastion_pip"
    resource_group_name = "dev-rg1"
    location            = "centralindia"
    allocation_method   = "Static"
    tags = {
      env = "dev"
    }
  }

  "pip_lb" = {
    pip_name            = "lb_pip"
    resource_group_name = "dev-rg1"
    location            = "centralindia"
    allocation_method   = "Static"
    tags = {
      env = "dev"
    }
  }
  "pip_vm" = {
    pip_name            = "vm_pip"
    resource_group_name = "dev-rg1"
    location            = "centralindia"
    allocation_method   = "Static"
    tags = {
      env = "dev"
    }
  }
}

sql_database = {
  "db" = {
    sql_database_name = "dev_sql_db"
    collation         = "SQL_Latin1_General_CP1_CI_AS"
    license_type      = "LicenseIncluded"
    max_size_gb       = 2
    sku_name          = "S0"
    enclave_type      = "VBS"
    tags = {
      env = "dev"
    }
    server_name         = "devsqlserver"
    resource_group_name = "dev-rg1"

  }
}

sql_server = {
  "server" = {
    sql_server_name     = "devsqlserver"
    resource_group_name = "dev-rg1"
    location            = "centralindia"
    minimum_tls_version = "1.2"
    tags = {
      env = "dev"
    }
    key_vault_name      = "dev-keyvault-dev-abhay"
    sql_server_username = "sql-db-username"
    sql_server_password = "sql-db-password"
    server_version      = "12.0"

  }
}

azure_virtual_network = {
  "vnet1" = {
    vnet_name           = "dev-vnet1"
    location            = "centralindia"
    resource_group_name = "dev-rg1"
    address_space       = ["10.0.0.0/16"]
    tags = {
      env = "dev"
    }
    subnet = {
      sub1 = {
        subnet_name      = "AzureBastionSubnet"
        address_prefixes = ["10.0.1.0/24"]
      }
      sub2 = {
        subnet_name      = "subnet-1"
        address_prefixes = ["10.0.2.0/24"]
      }
      sub3 = {
        subnet_name      = "subnet-3"
        address_prefixes = ["10.0.3.0/24"]
      }
    }
  }
}

virtual_machine = {
  "vm1" = {
    nic_name                      = "vm_nic"
    location                      = "centralindia"
    resource_group_name           = "dev-rg1"
    ip_configuration_name         = "vm_ip_config"
    private_ip_address_allocation = "Dynamic"
    vm_name                       = "vm1_dev"
    size                          = "Standard_F2"
    caching                       = "ReadWrite"
    storage_account_type          = "Standard_LRS"
    publisher                     = "Canonical"
    offer                         = "0001-com-ubuntu-server-jammy"
    sku                           = "22_04-lts"
    version_vm                    = "latest"
    virtual_network_name          = "dev-vnet1"
    pip_name                      = "vm_pip"
    key_vault_name                = "dev-keyvault-dev-abhay"
    vm_user_name                  = "vmuser"
    vm_pass_name                  = "vmpassword"
    subnet_name                   = "subnet-3"

  }
}
