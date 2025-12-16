resource_group = {
  "rg1" = {
    name     = "dev-rg"
    location = "eastus"
    tags = {
      env   = "dev"
      owner = "terraform"
    }

  }
}

storage_account = {
  "stg1" = {
    storage_account_name     = "devstorageaccountsingh"
    resource_group_name      = "dev-rg"
    location                 = "eastus"
    account_tier             = "Standard"
    account_replication_type = "GRS"
    tags = {
      env   = "dev"
      owner = "terraform"
      type  = "stoarge_Account"
    }

  }
}
