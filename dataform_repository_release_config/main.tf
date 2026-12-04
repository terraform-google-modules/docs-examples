resource "google_secret_manager_secret" "secret" {
  secret_id = "my_secret-${local.name_suffix}"

  replication {
    auto {}
  }
}

resource "google_secret_manager_secret_version" "secret_version" {
  secret = google_secret_manager_secret.secret.id

  secret_data = "secret-data-${local.name_suffix}"
}

resource "google_dataform_repository" "repository" {
  name   = "dataform_repository-${local.name_suffix}"
  region = "us-central1"

  git_remote_settings {
    url                                 = "https://github.com/OWNER/REPOSITORY.git"
    default_branch                      = "main"
    authentication_token_secret_version = google_secret_manager_secret_version.secret_version.id
  }

  workspace_compilation_overrides {
    default_database = "database"
    schema_suffix    = "_suffix"
    table_prefix     = "prefix_"
  }
}

resource "google_dataform_repository_release_config" "release" {
  project    = google_dataform_repository.repository.project
  region     = google_dataform_repository.repository.region
  repository = google_dataform_repository.repository.name

  name                       = "my_release-${local.name_suffix}"
  git_commitish              = "main"
  cron_schedule              = "0 7 * * *"
  time_zone                  = "America/New_York"
  release_compilation_result = "${google_dataform_repository.repository.id}/compilationResults/00000000-0000-0000-0000-000000000001"

  code_compilation_config {
    default_database              = "gcp-example-project"
    default_schema                = "example-dataset"
    default_location              = "us-central1"
    assertion_schema              = "example-assertion-dataset"
    database_suffix               = ""
    schema_suffix                 = ""
    table_prefix                  = ""
    builtin_assertion_name_prefix = "assert_"
    vars = {
      var1 = "value"
    }
    default_notebook_runtime_options {
      gcs_output_bucket                     = "gs://example-bucket"
      ai_platform_notebook_runtime_template = "projects/${google_dataform_repository.repository.project}/locations/${google_dataform_repository.repository.region}/notebookRuntimeTemplates/example-template"
      gcs_repository_snapshot_destination {
        repository_snapshot_uri = "gs://example-bucket/snapshots/"
      }
    }
    pipeline_config {
      pipeline_type = "DATAFORM"
      path          = "definitions"
    }
  }
}
