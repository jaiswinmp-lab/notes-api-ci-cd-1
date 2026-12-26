variable "subscription_id" {
  description = "Azure subscription ID"
  type        = string
}

variable "resource_group_name" {
  default = "rg-notes-api-final"
}

variable "location" {
  default = "Central India"
}

variable "acr_name" {
  default = "notesacrjaiswin31953"
}

variable "container_app_name" {
  default = "notes-api-app"
}

variable "environment_name" {
  default = "notes-api-env"
}
variable "acr_username" {
  type      = string
  sensitive = true
}

variable "acr_password" {
  type      = string
  sensitive = true
}
