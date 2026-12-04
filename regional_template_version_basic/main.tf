resource "google_parameter_manager_regional_template" "regional-template-basic" {
  location    = "us-central1"
  template_id = "regional-template-${local.name_suffix}"
}

resource "google_parameter_manager_regional_template_version" "regional-template-version-basic" {
  location            = "us-central1"
  template            = google_parameter_manager_regional_template.regional-template-basic.template_id
  template_version_id = "regional-template-version-${local.name_suffix}"
  template_data       = "app: my-app\nenv: {{.env}}\n"
}
