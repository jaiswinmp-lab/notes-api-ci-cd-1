output "container_app_url" {
  value = "https://${azurerm_container_app.notes_api.latest_revision_fqdn}"
}

output "container_app_name" {
  value = azurerm_container_app.notes_api.name
}
