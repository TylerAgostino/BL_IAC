resource "discord_role" "team" {
  server_id   = var.guild_id
  name        = var.name
  mentionable = true
  color       = local.team_color
  position    = var.role_position
  permissions = 2222085186637377
}
