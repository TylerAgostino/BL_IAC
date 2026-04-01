variable "guild_id" {
  description = "Discord guild (server) ID."
  type        = string
}

variable "season_num" {
  description = "Season number (e.g. 5). Used in all generated resource names."
  type        = number
}

variable "teams" {
  description = "List of teams to scaffold for the season. Each entry requires a name and accepts an optional emoji and color_hex."
  type = list(object({
    name      = string
    emoji     = optional(string, "")
    color_hex = optional(string, "#000000")
  }))
}

variable "bot_user_id" {
  description = <<-EOT
    Discord user ID of the bot account. When set, an explicit ALLOW overwrite is added
    for the bot on every channel so it retains access even though @everyone has
    VIEW_CHANNEL denied. Required if the bot does not hold the Administrator permission
    on the guild. Leave empty (default) if the bot is a guild administrator.
  EOT
  type        = string
  default     = ""
}
