variable "resource_group" {

  type = map(object({
    name     = string
    location = string
    tags     = map(string)
  }))
}

variable "storage_account" {
  type = map(object({
    storage_account_name     = string
    resource_group_name      = string
    location                 = string
    account_tier             = string
    account_replication_type = string
    tags                     = map(string)
  }))

}
