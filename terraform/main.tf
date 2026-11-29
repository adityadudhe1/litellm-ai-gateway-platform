resource "azurerm_resource_group" "this" {
  name     = var.resource_group_name
  location = var.location
}

resource "azurerm_cognitive_account" "this" {
  name                = var.openai_account_name
  location            = azurerm_resource_group.this.location
  resource_group_name = azurerm_resource_group.this.name
  kind     = "OpenAI"
  sku_name = "S0"
  custom_subdomain_name = var.openai_account_name
  public_network_access_enabled = true
  network_acls {
    default_action = "Allow"
  }
}
