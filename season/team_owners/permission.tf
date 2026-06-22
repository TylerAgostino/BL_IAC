# -----------------------------------------------------------------------------
# #team-owners — Season N Team Owners can read and write
# -----------------------------------------------------------------------------

resource "discord_channel_permission" "team_owners_deny_everyone" {
  channel_id   = discord_text_channel.team_owners.id
  type         = "role"
  overwrite_id = var.guild_id
  deny         = local.view_channel
  depends_on   = [discord_channel_permission.team_owners_allow_bot]
}

resource "discord_channel_permission" "team_owners_allow_drivers" {
  count = var.archived ? 0 : 1
  channel_id   = discord_text_channel.team_owners.id
  type         = "role"
  overwrite_id = discord_role.team_owners[0].id
  allow        = local.allow_read_write
}

resource "discord_channel_permission" "team_owners_allow_bot" {
  count = var.bot_user_id != "" ? 1 : 0

  channel_id   = discord_text_channel.team_owners.id
  type         = "user"
  overwrite_id = var.bot_user_id
  allow        = local.allow_read_write
}
