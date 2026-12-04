terraform {
  required_version = "~> 1.5"

  required_providers {
    azapi = {
      source  = "azure/azapi"
      version = "~> 2.0"
    }
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.0"
    }
  }
}

provider "azurerm" {
  features {}
}

data "azapi_client_config" "current" {}

data "azapi_resource" "resource_group" {
  count = var.resource_group_name != null ? 1 : 0

  name                   = var.resource_group_name
  parent_id              = data.azapi_client_config.current.subscription_resource_id
  type                   = "Microsoft.Resources/resourceGroups@2024-03-01"
  response_export_values = []
}

data "azapi_resource" "custom_location" {
  count = var.custom_location_id == null && var.custom_location_name != null ? 1 : 0

  name                   = var.custom_location_name
  parent_id              = local.resource_group_id
  type                   = "Microsoft.ExtendedLocation/customLocations@2021-08-15"
  response_export_values = []
}

locals {
  custom_location_parent_id = try(regex("^(/subscriptions/[0-9a-fA-F-]+/resourceGroups/[^/]+)/providers/Microsoft\\.ExtendedLocation/customLocations/[^/]+$", var.custom_location_id)[0], null)
  custom_location_id        = coalesce(var.custom_location_id, try(data.azapi_resource.custom_location[0].id, null))
  location                  = coalesce(var.location, try(data.azapi_resource.resource_group[0].location, null))
  resource_group_id = coalesce(
    var.resource_group_id,
    local.custom_location_parent_id,
    try(data.azapi_resource.resource_group[0].id, null),
  )
}

module "call1" {
  source = "../../"

  custom_location_id   = local.custom_location_id
  location             = local.location
  name                 = "lnetstatic"
  resource_group_id    = local.resource_group_id
  vm_switch_name       = var.vm_switch_name
  address_prefix       = "192.168.200.0/24"
  default_gateway      = "192.168.200.1"
  dns_servers          = ["192.168.200.222"]
  enable_telemetry     = var.enable_telemetry # see variables.tf
  ending_address       = "192.168.200.255"
  ip_allocation_method = "Static"
  logical_network_tags = {
    environment = "development"
  }
  starting_address = "192.168.200.0"
}

module "call2" {
  source = "../../"

  custom_location_id = local.custom_location_id
  location           = local.location
  name               = "lnetdynamic"
  resource_group_id  = local.resource_group_id
  vm_switch_name     = var.vm_switch_name
  enable_telemetry   = var.enable_telemetry # see variables.tf
}
