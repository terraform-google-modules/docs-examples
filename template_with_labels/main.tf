resource "google_parameter_manager_template" "template-with-labels" {
  template_id = "template-${local.name_suffix}"

  labels = {
    key1 = "val1"
    key2 = "val2"
    key3 = "val3"
    key4 = "val4"
    key5 = "val5"
  }
}
