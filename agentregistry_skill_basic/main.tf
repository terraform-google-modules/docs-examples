resource "google_agent_registry_skill" "default" {
  location     = "global"
  skill_id     = "test-skill-${local.name_suffix}"
  display_name = "Test Skill"
  target_state = "TARGET_STATE_DRAFT"
  type         = "SIMPLE"
}
