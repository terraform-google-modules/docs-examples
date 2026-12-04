# The VPC network must already exist with private service connection enabled.
data "google_compute_network" "vpc_network" {
  name = "ghe-vpc-network-${local.name_suffix}"
}

resource "google_secret_manager_secret" "private_key" {
  secret_id = "ghe-peered-pk-${local.name_suffix}"
  replication {
    auto {}
  }
}

resource "google_secret_manager_secret_version" "private_key_v1" {
  secret      = google_secret_manager_secret.private_key.id
  secret_data = "private-key-data-v1"
}

resource "google_secret_manager_secret" "webhook_secret" {
  secret_id = "ghe-peered-wh-${local.name_suffix}"
  replication {
    auto {}
  }
}

resource "google_secret_manager_secret_version" "webhook_secret_v1" {
  secret      = google_secret_manager_secret.webhook_secret.id
  secret_data = "webhook-secret-data-v1"
}

resource "google_secret_manager_secret" "oauth_secret" {
  secret_id = "ghe-peered-oauth-${local.name_suffix}"
  replication {
    auto {}
  }
}

resource "google_secret_manager_secret_version" "oauth_secret_v1" {
  secret      = google_secret_manager_secret.oauth_secret.id
  secret_data = "oauth-secret-data-v1"
}

resource "google_secret_manager_secret" "oauth_client_id" {
  secret_id = "ghe-peered-client-id-${local.name_suffix}"
  replication {
    auto {}
  }
}

resource "google_secret_manager_secret_version" "oauth_client_id_v1" {
  secret      = google_secret_manager_secret.oauth_client_id.id
  secret_data = "oauth-client-id-data-v1"
}

resource "google_cloudbuild_github_enterprise_config" "ghe_config_peered" {
  ghe_config_id  = "ghe-config-peered-${local.name_suffix}"
  location       = "us-central1"
  host_url       = "https://ghe-peered.example.com"
  app_id         = 12345
  peered_network = data.google_compute_network.vpc_network.id
  # Replace with a PEM-encoded CA certificate.
  ssl_ca = "-----BEGIN CERTIFICATE-----\n-----END CERTIFICATE-----\n"

  secrets {
    private_key_version_name     = google_secret_manager_secret_version.private_key_v1.name
    webhook_secret_version_name  = google_secret_manager_secret_version.webhook_secret_v1.name
    oauth_secret_version_name    = google_secret_manager_secret_version.oauth_secret_v1.name
    oauth_client_id_version_name = google_secret_manager_secret_version.oauth_client_id_v1.name
  }
}
