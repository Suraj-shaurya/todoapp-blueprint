variable "storage_accounts" {
  type = map(object({
    name                = string
    resource_group_name = string
    location            = string
    tier                = string
    replication_type    = string
  }))
}
