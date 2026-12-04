resource "google_parameter_manager_template" "template-basic" {
  template_id = "template-${local.name_suffix}"
  format      = "TEMPLATE_FORMAT_JSON"
}

resource "google_parameter_manager_template_version" "template-version-with-json-format" {
  template            = google_parameter_manager_template.template-basic.template_id
  template_version_id = "template-version-${local.name_suffix}"
  template_data = jsonencode({
    app = "my-app"
    env = "{{.env}}"
  })
}
