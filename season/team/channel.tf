resource "discord_text_channel" "team" {
  name                     = local.team_channel_name
  server_id                = var.guild_id
  category                 = var.category_id
  sync_perms_with_category = var.archived ? true : false
  position                 = var.position
}
