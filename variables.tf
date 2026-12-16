variable "extended_location_custom_locations" {
  description = <<EOT
Map of extended_location_custom_locations, attributes below
Required:
    - cluster_extension_ids
    - host_resource_id
    - location
    - name
    - namespace
    - resource_group_name
Optional:
    - display_name
    - host_type
    - authentication (block):
        - type (optional)
        - value (required)
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    cluster_extension_ids = list(string)
    host_resource_id      = string
    location              = string
    name                  = string
    namespace             = string
    resource_group_name   = string
    display_name          = optional(string)
    host_type             = optional(string)
    authentication = optional(object({
      type  = optional(string)
      value = string
    }))
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.extended_location_custom_locations : (
        can(regex("^[A-Za-z\\d.\\-_]*[A-Za-z\\d]$", v.name))
      )
    ])
    error_message = "supported alphanumeric characters and periods, underscores, hyphens. Name should end with an alphanumeric character."
  }
  validation {
    condition = alltrue([
      for k, v in var.extended_location_custom_locations : (
        length(v.resource_group_name) <= 90
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) > 90]"
  }
  validation {
    condition = alltrue([
      for k, v in var.extended_location_custom_locations : (
        !endswith(v.resource_group_name, ".")
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must not end with \".\"]"
  }
  validation {
    condition = alltrue([
      for k, v in var.extended_location_custom_locations : (
        length(v.resource_group_name) != 0
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) == 0]"
  }
  validation {
    condition = alltrue([
      for k, v in var.extended_location_custom_locations : (
        can(regex("^[-\\w._()]+$", v.resource_group_name))
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must match ^[-\\w._()]+$]"
  }
  validation {
    condition = alltrue([
      for k, v in var.extended_location_custom_locations : (
        length(trimspace(v.location)) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.extended_location_custom_locations : (
        can(regex("^[a-zA-Z0-9][a-zA-Z0-9-.]{0,252}$", v.namespace))
      )
    ])
    error_message = "namespace must be between 1 and 253 characters in length and may contain only letters, numbers, periods (.), hyphens (-), and must begin with a letter or number."
  }
  validation {
    condition = alltrue([
      for k, v in var.extended_location_custom_locations : (
        can(regex("^(/[^/]+/[^/]+)+$", v.host_resource_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.extended_location_custom_locations : (
        v.host_type == null || (contains(["Kubernetes"], v.host_type))
      )
    ])
    error_message = "must be one of: \"Kubernetes\""
  }
  validation {
    condition = alltrue([
      for k, v in var.extended_location_custom_locations : (
        v.display_name == null || (length(v.display_name) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.extended_location_custom_locations : (
        v.authentication == null || (v.authentication.type == null || (length(v.authentication.type) > 0))
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.extended_location_custom_locations : (
        v.authentication == null || (can(base64decode(v.authentication.value)))
      )
    ])
    error_message = "must be valid base64"
  }
  # Note: 2 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

