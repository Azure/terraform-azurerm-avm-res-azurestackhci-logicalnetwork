# terraform-azurerm-avm-res-azurestackhci-logical_network

Module to provision azure stack hci logical networks.

## Example prerequisites

The examples require an existing Azure resource group and a registered Azure
Stack HCI cluster with an Arc custom location and the configured virtual switch.
CI receives the custom location resource ID, region, and virtual switch name
from the shared Azure Local fixture projection. The examples derive the existing
resource group from the custom location and read the fixture dependencies only;
they never create or destroy the fixture.

For local use, set `ARM_SUBSCRIPTION_ID` and supply `resource_group_name` and
`custom_location_name`. The ID-based `custom_location_id`, `resource_group_id`,
`location`, and `vm_switch_name` inputs can be supplied directly instead. The
logical network created by each example is the only environment-specific
resource managed and cleaned up by the example.
