terraform {
  required_version = ">= 1.3"

  required_providers {
    discord = {
      source  = "Lucky3028/discord"
      version = "~> 2.5"
    }
  }
  backend "local" {
    path = "terraform.tfstate"
  }
}

provider "discord" {
  token = var.discord_token
}

module "season-15" {
  source = "./season"
  guild_id    = var.guild_id
  season_num   = "15"
  teams        = [
    { name = "Hail Satin",  emoji = "😡", color_hex = "#a84300" },
    { name = "Monstars",  emoji = "👾", color_hex = "#a84300" },
    { name = "Snack Attack",     emoji = "🍟", color_hex = "#a84300" },
    { name = "Party Animals",  emoji = "🦓", color_hex = "#a84300" },
    { name = "Flying Donut",     emoji = "🍩", color_hex = "#a84300" },
    { name = "Cereal Team Six",  emoji = "🥣", color_hex = "#a84300" },
    { name = "Babs and the Cocks",  emoji = "🐓", color_hex = "#a84300" },
  ]
  bot_user_id  = var.bot_user_id
  drivers_role_position = 44
  team_owners_role_position = 43
  teams_role_start_position = 1
}
