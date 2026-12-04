resource "google_dataplex_entry_group" "entry_group" {
  entry_group_id = "my-entry-group-${local.name_suffix}"
  location       = "us-central1"
}

resource "google_bigquery_data_transfer_config" "metadata_config" {
  display_name   = "my-metadata-config-${local.name_suffix}"
  location       = google_dataplex_entry_group.entry_group.location
  data_source_id = "mysql"
  disabled       = true

  metadata_destination {
    dataplex_configuration {
      entry_group = google_dataplex_entry_group.entry_group.name
    }
  }

  params = {
    "connector.endpoint.host"           = "127.0.0.1"
    "connector.endpoint.port"           = "3306"
    "connector.database"                = "testdb"
    "connector.authentication.username" = "testuser"
    "connector.authentication.password" = "testpass"
    "assets"                            = "[\"testdb.testtable\"]"
  }

  lifecycle {
    ignore_changes = [params]
  }
}
