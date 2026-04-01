module "teams" {
  count = length(var.teams)
  name = var.teams[count.index].name
  position = count.index + 5
  source = "./team"
  bot_user_id = var.bot_user_id
  guild_id    = var.guild_id
  category_id = discord_category_channel.season.id
}

module "team_owners" {
  source = "./team_owners"
  bot_user_id = var.bot_user_id
  guild_id    = var.guild_id
  season_num   = var.season_num
  category_id = discord_category_channel.season.id
  position = 4
}
