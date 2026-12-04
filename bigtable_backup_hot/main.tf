resource "google_bigtable_instance" "instance" {
  name = "bt-inst-${local.name_suffix}"
  cluster {
    cluster_id   = "bt-c-${local.name_suffix}"
    zone         = "us-central1-b"
    num_nodes    = 1
    storage_type = "SSD"
  }

  deletion_protection = false
}

resource "google_bigtable_table" "table" {
  name          = "bt-table-${local.name_suffix}"
  instance_name = google_bigtable_instance.instance.name

  column_family {
    family = "cf"
  }
}

resource "time_static" "backup_time" {}

resource "google_bigtable_backup" "backup" {
  backup_id            = "bt-backup-${local.name_suffix}"
  instance             = google_bigtable_instance.instance.name
  cluster              = google_bigtable_instance.instance.cluster[0].cluster_id
  source_table         = google_bigtable_table.table.id
  expire_time          = timeadd(time_static.backup_time.rfc3339, "72h")
  backup_type          = "HOT"
  hot_to_standard_time = timeadd(time_static.backup_time.rfc3339, "36h")
}
