module "teams" {
  count = length(var.teams)
  name = var.teams[count.index].name
  position = count.index + 21
  source = "./team"
  bot_user_id = var.bot_user_id
  guild_id    = var.guild_id
  category_id = discord_category_channel.season.id
  color_hex = var.teams[count.index].color_hex
  emoji = var.teams[count.index].emoji
  role_position = var.teams_role_start_position - count.index + length(var.teams) - 1
}

module "team_owners" {
  source = "./team_owners"
  bot_user_id = var.bot_user_id
  guild_id    = var.guild_id
  season_num   = var.season_num
  category_id = discord_category_channel.season.id
  position = 2
  role_position = var.team_owners_role_position
}
