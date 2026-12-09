resource "azurerm_extended_location_custom_location" "extended_location_custom_locations" {
  for_each = var.extended_location_custom_locations

  cluster_extension_ids = each.value.cluster_extension_ids
  host_resource_id      = each.value.host_resource_id
  location              = each.value.location
  name                  = each.value.name
  namespace             = each.value.namespace
  resource_group_name   = each.value.resource_group_name
  display_name          = each.value.display_name
  host_type             = each.value.host_type

  dynamic "authentication" {
    for_each = each.value.authentication != null ? [each.value.authentication] : []
    content {
      type  = authentication.value.type
      value = authentication.value.value
    }
  }

  dynamic "timeouts" {
    for_each = each.value.timeouts != null ? [each.value.timeouts] : []
    content {
      create = timeouts.value.create
      delete = timeouts.value.delete
      read   = timeouts.value.read
      update = timeouts.value.update
    }
  }
}

