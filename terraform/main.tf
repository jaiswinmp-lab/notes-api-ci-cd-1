data "azurerm_resource_group" "existing" {
  name = var.resource_group_name
}

resource "azurerm_container_app_environment" "notes_env" {
  name                = var.environment_name
  location            = data.azurerm_resource_group.existing.location
  resource_group_name = data.azurerm_resource_group.existing.name
}

resource "azurerm_container_app" "notes_api" {
  name                         = var.container_app_name
  container_app_environment_id = azurerm_container_app_environment.notes_env.id
  resource_group_name          = data.azurerm_resource_group.existing.name
  revision_mode                = "Single"

  secret {
    name  = "acr-password"
    value = var.acr_password
  }

  registry {
    server               = "${var.acr_name}.azurecr.io"
    username             = var.acr_username
    password_secret_name = "acr-password"
  }

  template {
    min_replicas = 1
    max_replicas = 1

    container {
      name   = "notes-api"
      image  = "${var.acr_name}.azurecr.io/notes-api:v2"
      cpu    = 0.25
      memory = "0.5Gi"
    }
  }

  ingress {
    external_enabled = true
    target_port      = 5000
    transport        = "auto"

    traffic_weight {
      percentage      = 100
      latest_revision = true
    }
  }
}
