resource "google_parameter_manager_template" "template-basic" {
  template_id = "template-${local.name_suffix}"
}

resource "google_parameter_manager_template_version" "template-version-basic" {
  template            = google_parameter_manager_template.template-basic.template_id
  template_version_id = "template-version-${local.name_suffix}"
  template_data       = "app: my-app\nenv: {{.env}}\n"
}
