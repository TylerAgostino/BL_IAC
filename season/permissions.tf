# -----------------------------------------------------------------------------
# Season category
# -----------------------------------------------------------------------------

resource "discord_channel_permission" "category_deny_everyone" {
  channel_id   = discord_category_channel.season.id
  type         = "role"
  overwrite_id = var.guild_id
  deny         = local.view_channel
  depends_on   = [discord_channel_permission.category_allow_bot,  discord_text_channel.registration, discord_forum_channel.info, module.teams, module.team_owners]
}

resource "discord_channel_permission" "category_allow_bot" {
  count = var.bot_user_id != "" ? 1 : 0

  channel_id   = discord_category_channel.season.id
  type         = "user"
  overwrite_id = var.bot_user_id
  allow        = local.allow_read_write
  depends_on   = [ discord_text_channel.registration, discord_forum_channel.info, module.teams, module.team_owners]
}

resource "discord_channel_permission" "info_deny_drivers_post" {
  channel_id   = discord_forum_channel.info.id
  type         = "role"
  overwrite_id = discord_role.season_drivers.id
  allow        = local.view_channel + local.read_message_history
  deny         = local.send_messages + local.react + local.send_in_threads
  depends_on   = [discord_channel_permission.category_allow_bot, discord_text_channel.registration, discord_forum_channel.info, module.teams, module.team_owners]
}
