resource "google_integrations_sfdc_channel" "example" {
  location      = "us-east4"
  sfdc_instance = "my-sfdc-instance"
  display_name  = "test-sfdc-channel-${local.name_suffix}"
  channel_topic = "/data/ChangeEvents"
  description   = "SFDC channel description"
}
