variable "custom_location_id" {
  type        = string
  default     = null
  description = "The full ARM resource ID of the existing custom location."
}

variable "custom_location_name" {
  type        = string
  default     = null
  description = "The custom location name. Used for local runs when `custom_location_id` is not supplied."
}

variable "enable_telemetry" {
  type        = bool
  default     = true
  description = <<DESCRIPTION
This variable controls whether or not telemetry is enabled for the module.
For more information see <https://aka.ms/avm/telemetryinfo>.
If it is set to false, then no telemetry will be collected.
DESCRIPTION
}

variable "location" {
  type        = string
  default     = null
  description = "The Azure region for the logical network. If omitted, the resource group location is used for name-based local runs."
}

variable "logical_network_name" {
  type        = string
  default     = "avm-e2e-logical-network-default"
  description = "The name of the logical network."
}

variable "resource_group_id" {
  type        = string
  default     = null
  description = "The full ARM resource ID of the existing resource group. Derived from `custom_location_id` when omitted."
}

variable "resource_group_name" {
  type        = string
  default     = null
  description = "The existing resource group name. Used for local runs when resource IDs are not supplied."
}

variable "vm_switch_name" {
  type        = string
  default     = "ConvergedSwitch(managementcomputestorage)"
  description = "The virtual switch name exposed by the existing Azure Local cluster."
}
