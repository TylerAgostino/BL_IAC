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
    { name = "Team 1",  emoji = "1️⃣", color_hex = "#3498db" },
    { name = "Team Two",  emoji = "2️⃣", color_hex = "#3498db" },
    { name = "Team Three",     emoji = "3️⃣", color_hex = "#3498db" },
    { name = "Team Team",  emoji = "4️⃣", color_hex = "#3498db" },
    { name = "Team Team Team",     emoji = "5️⃣", color_hex = "#3498db" },
    { name = "Team Six",  emoji = "6️⃣", color_hex = "#3498db" },
  ]
  bot_user_id  = var.bot_user_id
}
