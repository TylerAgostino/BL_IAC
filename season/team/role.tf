resource "discord_role" "team" {
  server_id   = var.guild_id
  name        = var.name
  mentionable = true
  color       = local.team_color
}
