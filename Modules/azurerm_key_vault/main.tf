data "azurerm_client_config" "current" {}

resource "azurerm_key_vault" "kv" {
  for_each                    = var.key_vaults
  name                        = each.value.name
  location                    = each.value.location
  resource_group_name         = each.value.resource_group_name
  enabled_for_disk_encryption = true
  tenant_id                   = data.azurerm_client_config.current.tenant_id
  soft_delete_retention_days  = 7
  purge_protection_enabled    = false

  sku_name = "standard"

  access_policy {
    tenant_id = data.azurerm_client_config.current.tenant_id
    object_id = data.azurerm_client_config.current.object_id

    key_permissions = [
      "Get",
    ]

    secret_permissions = [
      "Backup",
      "Delete",
      "Get",
      "List",
      "Purge",
      "Recover",
      "Restore",
      "Set"
    ]

    storage_permissions = [
      "Get",
    ]
  }
  
}
resource "azurerm_key_vault_secret" "vm_username" {
  for_each    = azurerm_key_vault.kv
  name        = "vmusername"
  value       = "vmusername"
  key_vault_id = each.value.id
}

resource "azurerm_key_vault_secret" "vm_password" {
  for_each    = azurerm_key_vault.kv
  name        = "vmpassword"
  value       = "SuperSecurePassword123!"
  key_vault_id = each.value.id
}
