variable "emoji" {
  description = "Emoji to prepend to each team channel name, separated by the league separator (e.g. '🍭・snack-attack'). Leave empty for no emoji."
  type        = string
  default     = ""
}

variable "name" {
  description = "Team name. Used in the channel name and role name for each team."
  type        = string
}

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

variable "color_hex" {
  description = "Hex code for the team role color (e.g. 'ff0000' for red)."
  type        = string
  default = "#a84300"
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

variable "role_position" {
  description = "Position index for the Season N Team Owners role. Lower numbers are higher up in the role list. Default is 2 (below Drivers role)."
  type        = number
  default     = 2
}

variable "archived" {
  description = "Indicates whether the season is archived."
  type        = bool
  default     = false
}
