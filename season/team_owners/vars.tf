variable "category_id" {
  description = "Discord category ID under which the team channels will be created."
  type        = string
}

variable "position" {
  description = "Position of the team channel within the category."
  type        = number
}

variable "guild_id" {
  description = "Discord guild (server) ID."
  type        = string
}

variable "season_num" {
  description = "Season number. Used in the role name for the team owners."
  type        = number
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
