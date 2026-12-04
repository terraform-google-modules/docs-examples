resource "google_parameter_manager_regional_template" "regional-template-basic" {
  location    = "us-central1"
  template_id = "regional_template-${local.name_suffix}"
}
