resource "google_certificate_manager_dns_authorization" "default" {
  name        = "dns-auth-${local.name_suffix}"
  location    = "global"
  description = "The default dns with tags"
  domain      = "subdomain-${local.name_suffix}.hashicorptest.com"
  tags = {
    (data.google_tags_tag_key.tag_key.namespaced_name) = data.google_tags_tag_value.tag_value.short_name
  }
}

data "google_project" "project" {}

data "google_tags_tag_key" "tag_key" {
  parent     = data.google_project.project.id
  short_name = "tag_key-${local.name_suffix}"
}

data "google_tags_tag_value" "tag_value" {
  parent     = data.google_tags_tag_key.tag_key.id
  short_name = "tag_value-${local.name_suffix}"
}
