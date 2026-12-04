resource "google_bigquery_dataset" "managed_table" {
  dataset_id    = "my_dataset-${local.name_suffix}"
  friendly_name = "foo"
  description   = "bar"
  location      = "US"
}

resource "google_bigquery_table" "managed_table" {
  deletion_protection = false
  dataset_id          = google_bigquery_dataset.managed_table.dataset_id
  table_id            = "my_table"
  schema              = "[{\"name\":\"name\",\"type\":\"STRING\"},{\"name\":\"x\",\"type\":\"INTEGER\"}]"
}

resource "google_bigquery_data_transfer_config" "managed_table_config" {
  display_name           = "my-managed-table-config-${local.name_suffix}"
  location               = google_bigquery_dataset.managed_table.location
  data_source_id         = "google_cloud_storage"
  destination_dataset_id = google_bigquery_dataset.managed_table.dataset_id
  managed_table_type     = "NATIVE"
  disabled               = true

  params = {
    data_path_template              = "gs://my-bucket-${local.name_suffix}/*.json"
    destination_table_name_template = google_bigquery_table.managed_table.table_id
    file_format                     = "JSON"
    max_bad_records                 = 0
    write_disposition               = "APPEND"
  }
}
