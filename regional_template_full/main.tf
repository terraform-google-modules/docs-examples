resource "google_parameter_manager_regional_template" "regional-template-full" {
  location    = "us-central1"
  template_id = "regional_template-${local.name_suffix}"
  format      = "TEMPLATE_FORMAT_JSON"

  labels = {
    key1 = "val1"
    key2 = "val2"
    key3 = "val3"
    key4 = "val4"
    key5 = "val5"
  }
}
