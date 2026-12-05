resource "google_vmmigration_group" "default" {
  location = "us-central1"
  group_id = "my-group-${local.name_suffix}"
}
