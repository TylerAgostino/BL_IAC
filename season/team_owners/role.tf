resource "discord_role" "team_owners" {
  server_id   = var.guild_id
  name        = "Season ${var.season_num} Team Owners"
  mentionable = true
  color = local.color
  position    = var.role_position
  permissions = 2222085186637377
}
