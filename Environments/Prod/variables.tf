variable "rgs" {
  type = map(object({
    name       = string
    location   = string
    managed_by = string
    tags       = map(string)
  }))
}





 variable "networks" {}
 variable "public_ips" {}
variable "key_vaults" {
  
}

variable "vms" {
  type = map(object(
    {
      nic_name               = string
      location               = string
      rg_name                = string
      vnet_name              = string
      subnet_name            = string
      pip_name               = string
      vm_name                = string
      size                   = string
      # source_image_reference = map(string)
      publisher = string
      offer    = string
      sku    = string
      version = string
      kv_name = string
    }
    ))
    }

variable "storage_accounts" {
  type = map(object({
    name                = string
    resource_group_name = string
    location            = string
    tier                = string
    replication_type    = string
  }))
}