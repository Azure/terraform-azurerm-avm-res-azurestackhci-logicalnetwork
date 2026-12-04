mock_provider "azapi" {
  mock_data "azapi_client_config" {
    defaults = {
      subscription_resource_id = "/subscriptions/00000000-0000-0000-0000-000000000000"
    }
  }
}
mock_provider "azurerm" {}

variables {
  custom_location_id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/hci-fixture/providers/Microsoft.ExtendedLocation/customLocations/hci-fixture"
  enable_telemetry   = false
  location           = "eastus"
  vm_switch_name     = "FixtureSwitch"
}

run "default_uses_projected_fixture" {
  command = plan

  module {
    source = "./examples/default"
  }

  assert {
    condition     = local.resource_group_id == "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/hci-fixture"
    error_message = "The projected custom location must identify the fixture resource group without managing it."
  }

  assert {
    condition     = local.custom_location_id == var.custom_location_id && local.location == var.location && length(data.azapi_resource.resource_group) == 0 && length(data.azapi_resource.custom_location) == 0
    error_message = "Projected fixture dependencies must be consumed directly without reading or managing fixture resources."
  }
}

run "dhcp_uses_projected_fixture" {
  command = plan

  module {
    source = "./examples/dhcp"
  }

  assert {
    condition     = local.resource_group_id == "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/hci-fixture"
    error_message = "The projected custom location must identify the fixture resource group without managing it."
  }

  assert {
    condition     = local.custom_location_id == var.custom_location_id && local.location == var.location && length(data.azapi_resource.resource_group) == 0 && length(data.azapi_resource.custom_location) == 0
    error_message = "Projected fixture dependencies must be consumed directly without reading or managing fixture resources."
  }
}

run "multi_uses_projected_fixture" {
  command = plan

  module {
    source = "./examples/multi"
  }

  assert {
    condition     = local.resource_group_id == "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/hci-fixture"
    error_message = "The projected custom location must identify the fixture resource group without managing it."
  }

  assert {
    condition     = local.custom_location_id == var.custom_location_id && local.location == var.location && length(data.azapi_resource.resource_group) == 0 && length(data.azapi_resource.custom_location) == 0
    error_message = "Projected fixture dependencies must be consumed directly without reading or managing fixture resources."
  }
}

run "static_uses_projected_fixture" {
  command = plan

  module {
    source = "./examples/static"
  }

  assert {
    condition     = local.resource_group_id == "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/hci-fixture"
    error_message = "The projected custom location must identify the fixture resource group without managing it."
  }

  assert {
    condition     = local.custom_location_id == var.custom_location_id && local.location == var.location && length(data.azapi_resource.resource_group) == 0 && length(data.azapi_resource.custom_location) == 0
    error_message = "Projected fixture dependencies must be consumed directly without reading or managing fixture resources."
  }
}
