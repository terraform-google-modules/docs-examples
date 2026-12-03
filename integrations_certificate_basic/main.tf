resource "google_integrations_certificate" "example" {
  location     = "us-east4"
  display_name = "test-certificate-${local.name_suffix}"

  raw_certificate {
    ssl_certificate       = file("test-fixtures/cert.pem")
    encrypted_private_key = file("test-fixtures/private-key.pem")
  }
}
