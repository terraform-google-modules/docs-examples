resource "google_integration_connectors_custom_connector" "default" {
  name                  = "custom-conn-${local.name_suffix}"
  custom_connector_type = "OPEN_API"
}
