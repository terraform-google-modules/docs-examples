resource "google_integration_connectors_custom_connector" "default" {
  name                  = "custom-conn-${local.name_suffix}"
  custom_connector_type = "OPEN_API"
  display_name          = "My Custom Connector"
  description           = "A custom connector for Integration Connectors."
  logo                  = "https://example.com/logo.png"
  labels                = {"intent" = "example"}
}
