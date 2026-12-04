resource "google_integrations_auth_config" "auth_config" {
  location     = "us-east4"
  display_name = "sfdc-authconfig-full-${local.name_suffix}"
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
  display_name      = "sfdc-instance-full-${local.name_suffix}"
  description       = "Full SFDC instance created via Terraform"
  sfdc_org_id       = "00D000000000001"
  service_authority = "sfdc-org-full-${local.name_suffix}.my.salesforce.com"
  auth_config_id    = [basename(google_integrations_auth_config.auth_config.name)]
}
