resource "google_integrations_certificate" "example" {
  location           = "us-east4"
  display_name       = "test-certificate-${local.name_suffix}-updated"
  description        = "Updated certificate description"
  certificate_status = "EXPIRED"

  raw_certificate {
    ssl_certificate       = file("test-fixtures/cert-2.pem")
    encrypted_private_key = file("test-fixtures/private-key-2.pem")
    passphrase            = "tf-test-passphrase-1"
  }
}
