resource "google_vmmigration_group" "default" {
  location              = "us-central1"
  group_id              = "my-group-full-${local.name_suffix}"
  display_name          = "Initial display name"
  description           = "Initial group description"
  migration_target_type = "MIGRATION_TARGET_TYPE_DISKS"
}
