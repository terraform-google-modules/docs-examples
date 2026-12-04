resource "google_parameter_manager_template" "template-basic" {
  template_id = "template-${local.name_suffix}"
}
