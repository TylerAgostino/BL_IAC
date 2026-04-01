variable "discord_token" {
  description = "Discord bot token. Pass via TF_VAR_discord_token environment variable or a .tfvars file — never commit to source control."
  type        = string
  sensitive   = true
}

variable "guild_id" {
  description = "Discord guild (server) ID."
  type        = string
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
