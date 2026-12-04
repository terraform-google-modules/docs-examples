resource "google_parameter_manager_template" "template-with-format" {
  template_id = "template-${local.name_suffix}"
  format = "TEMPLATE_FORMAT_JSON"
}
