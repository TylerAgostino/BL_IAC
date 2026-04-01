resource "discord_role" "team_owners" {
  server_id   = var.guild_id
  name        = "Season ${var.season_num} Team Owners"
  mentionable = true
}
