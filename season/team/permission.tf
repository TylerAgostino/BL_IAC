resource "discord_channel_permission" "team_deny_everyone" {
  channel_id   = discord_text_channel.team.id
  type         = "role"
  overwrite_id = var.guild_id
  deny         = local.view_channel
  depends_on   = [discord_channel_permission.team_allow_bot]
}

resource "discord_channel_permission" "team_allow_role" {
  count = var.archived ? 0 : 1
  channel_id   = discord_text_channel.team.id
  type         = "role"
  overwrite_id = discord_role.team[0].id
  allow        = local.allow_read_write
}

resource "discord_channel_permission" "team_allow_bot" {
  # Collapses to zero instances when bot_user_id is not set, creating no resources.
  count = var.bot_user_id != "" ? 1 : 0

  channel_id   = discord_text_channel.team.id
  type         = "user"
  overwrite_id = var.bot_user_id
  allow        = local.allow_read_write
}
