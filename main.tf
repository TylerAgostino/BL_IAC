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
  source     = "./season"
  guild_id   = var.guild_id
  season_num = "15"
  teams = [
    { name = "Hail Satin", emoji = "😡", color_hex = "#a84300" },
    { name = "Monstars", emoji = "👾", color_hex = "#a84300" },
    { name = "Snack Attack", emoji = "🍟", color_hex = "#a84300" },
    { name = "Party Animals", emoji = "🦓", color_hex = "#a84300" },
    { name = "Flying Donut", emoji = "🍩", color_hex = "#a84300" },
    { name = "Cereal Team Six", emoji = "🥣", color_hex = "#a84300" },
    { name = "Babs Burger Boys", emoji = "🍔", color_hex = "#a84300" },
  ]
  bot_user_id                  = var.bot_user_id
  teams_channel_start_position = 80
  team_owners_position         = 79
  drivers_role_position        = 40
  team_owners_role_position    = 39
  teams_role_start_position    = 6
  category_position            = 13
  info_position                = 78
  archived                     = true
}


module "season-16" {
  source     = "./season"
  guild_id   = var.guild_id
  season_num = "16"
  teams = [
    { name = "Flying Donut", emoji = "🍩", color_hex = "#a84300" },
    { name = "Red Tails", emoji = "🛩️", color_hex = "#a84300" },
    { name = "Stick 'n Balls", emoji = "🏏", color_hex = "#a84300" },
    { name = "Mom's Veggies", emoji = "🍆", color_hex = "#a84300" },
    { name = "Cereal Team 6", emoji = "🥣", color_hex = "#a84300" },
    { name = "Elemelons", emoji = "🍉", color_hex = "#a84300" }
  ]
  bot_user_id               = var.bot_user_id
  drivers_role_position     = 40
  info_position             = 18
  team_owners_role_position = 47
  teams_role_start_position = 16
}

module "season-17" {
  source     = "./season"
  guild_id   = var.guild_id
  season_num = "17"
  teams = [
    { name = "Team 1", emoji = "5️⃣", color_hex = "#a84300" },
    { name = "Team 2", emoji = "5️⃣", color_hex = "#a84300" },
    { name = "Team 3", emoji = "5️⃣", color_hex = "#a84300" },
    { name = "Team 4", emoji = "5️⃣", color_hex = "#a84300" },
    { name = "Team 5", emoji = "5️⃣", color_hex = "#a84300" },
    { name = "Team 6", emoji = "5️⃣", color_hex = "#a84300" },
    { name = "Team 7", emoji = "5️⃣", color_hex = "#a84300" }
  ]
  bot_user_id               = var.bot_user_id
  drivers_role_position     = 3
  team_owners_position      = 30
  teams_role_start_position = 5
  team_owners_role_position = 1
}
