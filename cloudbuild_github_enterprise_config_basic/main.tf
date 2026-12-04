resource "google_secret_manager_secret" "private_key" {
  secret_id = "ghe-private-key-${local.name_suffix}"
  replication {
    auto {}
  }
}

resource "google_secret_manager_secret_version" "private_key_v1" {
  secret      = google_secret_manager_secret.private_key.id
  secret_data = "private-key-data-v1"
}

resource "google_secret_manager_secret" "webhook_secret" {
  secret_id = "ghe-webhook-secret-${local.name_suffix}"
  replication {
    auto {}
  }
}

resource "google_secret_manager_secret_version" "webhook_secret_v1" {
  secret      = google_secret_manager_secret.webhook_secret.id
  secret_data = "webhook-secret-data-v1"
}

resource "google_secret_manager_secret" "oauth_secret" {
  secret_id = "ghe-oauth-secret-${local.name_suffix}"
  replication {
    auto {}
  }
}

resource "google_secret_manager_secret_version" "oauth_secret_v1" {
  secret      = google_secret_manager_secret.oauth_secret.id
  secret_data = "oauth-secret-data-v1"
}

resource "google_secret_manager_secret" "oauth_client_id" {
  secret_id = "ghe-oauth-client-id-${local.name_suffix}"
  replication {
    auto {}
  }
}

resource "google_secret_manager_secret_version" "oauth_client_id_v1" {
  secret      = google_secret_manager_secret.oauth_client_id.id
  secret_data = "oauth-client-id-data-v1"
}

resource "google_cloudbuild_github_enterprise_config" "ghe_config" {
  ghe_config_id = "ghe-config-${local.name_suffix}"
  location      = "us-central1"
  host_url      = "https://ghe.example.com"
  app_id        = 12345

  secrets {
    private_key_version_name     = google_secret_manager_secret_version.private_key_v1.name
    webhook_secret_version_name  = google_secret_manager_secret_version.webhook_secret_v1.name
    oauth_secret_version_name    = google_secret_manager_secret_version.oauth_secret_v1.name
    oauth_client_id_version_name = google_secret_manager_secret_version.oauth_client_id_v1.name
  }
}
