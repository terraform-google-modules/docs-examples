resource "google_agent_registry_skill" "skill" {
  location     = "global"
  skill_id     = "ar-skill-${local.name_suffix}"
  display_name = "Test Skill"
  target_state = "TARGET_STATE_DRAFT"
  type         = "SIMPLE"
}

resource "google_agent_registry_skill_revision" "default" {
  location          = google_agent_registry_skill.skill.location
  skill             = google_agent_registry_skill.skill.canonical_skill_id
  skill_revision_id = "ar-rev-${local.name_suffix}"

  archive_upload_source {
    archive_content = "UEsDBBQAAAAIAAAAIQBjo8AGRgAAAFMAAAAIAAAAU0tJTEwubWTT1dXlykvMTbVSyK3ULUktLtEtzs7MyeFKSS1OLsosKMnMz7NSUHJUAEkpgKWUuHSBepQVQkAiwWDFYGZyfl5Jal6JHhcAUEsBAhQDFAAAAAgAAAAhAGOjwAZGAAAAUwAAAAgAAAAAAAAAAAAAAIABAAAAAFNLSUxMLm1kUEsFBgAAAAABAAEANgAAAGwAAAAAAA=="
  }
}
