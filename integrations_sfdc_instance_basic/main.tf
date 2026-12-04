resource "google_integrations_auth_config" "auth_config" {
  location     = "us-east4"
  display_name = "sfdc-authconfig-${local.name_suffix}"
  decrypted_credential {
    credential_type = "USERNAME_AND_PASSWORD"
    username_and_password {
      username = "test-username"
      password = "test-password"
    }
  }
}

resource "google_integrations_sfdc_instance" "example" {
  location          = "us-east4"
  display_name      = "sfdc-instance-${local.name_suffix}"
  service_authority = "sfdc-org-${local.name_suffix}.my.salesforce.com"
  auth_config_id    = [basename(google_integrations_auth_config.auth_config.name)]
}
