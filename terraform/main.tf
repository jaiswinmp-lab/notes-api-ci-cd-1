
terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "4.7.0"
    }
  }
}

provider "docker" {}

# Build the Notes API Docker image
resource "docker_image" "notes_api" {
  name = "notes-api:latest"

  build {
    context    = "${path.module}/.."
    dockerfile = "Dockerfile"
  }

  keep_locally = true
}

# Create and start the Notes API container
resource "docker_container" "notes_api" {
  name  = "notes-api-container"
  image = docker_image.notes_api.image_id

  ports {
    internal = 5000
    external = 5000
  }
}

# Display application URL
output "notes_api_url" {
  value = "http://localhost:5000"
}
