terraform {
  required_version = ">= 1.3"

  required_providers {
    discord = {
      source  = "Lucky3028/discord"
      version = "~> 2.5"
    }
  }
  backend "local" {
    # path = "terraform.tfstate"
    path = "beer.tfstate"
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
    { name = "Babs Burger Boys",  emoji = "🍔", color_hex = "#a84300" },
  ]
  bot_user_id  = var.bot_user_id
  drivers_role_position = 40
  team_owners_role_position = 39
  teams_role_start_position = 6
  archived = true
}


module "season-16" {
  source = "./season"
  guild_id    = var.guild_id
  season_num   = "16"
  teams        = [
    { name = "Team 1",  emoji = "1️⃣", color_hex = "#a84300" },
    { name = "Team 2",  emoji = "2️⃣", color_hex = "#a84300" },
    { name = "Team 3",  emoji = "3️⃣", color_hex = "#a84300" },
    { name = "Team 4",  emoji = "4️⃣", color_hex = "#a84300" },
    { name = "Team 5",  emoji = "5️⃣", color_hex = "#a84300" },
    { name = "Team 6",  emoji = "6️⃣", color_hex = "#a84300" },
    { name = "Team 7",  emoji = "7️⃣", color_hex = "#a84300" },
  ]
  bot_user_id  = var.bot_user_id
  drivers_role_position = 40
  team_owners_role_position = 39
  teams_role_start_position = 6
}
