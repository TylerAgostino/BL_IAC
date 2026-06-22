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

variable "season_role_color_hex" {
  description = "Hex color code for the season-wide roles (e.g. Drivers, Team Owners)."
  type        = string
  default     = "#3498db"
}

variable "category_position" {
  description = "Position index for the season category. Lower numbers are higher up in the channel list. Default is 4 (below Announcements, Rules, and General)."
  type        = number
  default     = 4
}

variable "drivers_role_position" {
  description = "Position index for the Season N Drivers role. Lower numbers are higher up in the role list. Default is 1 (below @everyone)."
  type        = number
  default     = 1
}

variable "team_owners_role_position" {
  description = "Position index for the Season N Team Owners role. Lower numbers are higher up in the role list. Default is 2 (below Drivers role)."
  type        = number
  default     = 2
}

variable "teams_role_start_position" {
  description = "Starting position index for the Season N Team 1, Team 2, etc. roles. Each team role is assigned a consecutive position starting from this index. Default is 3 (below Drivers and Team Owners roles)."
  type        = number
  default     = 3
}

variable "teams_channel_start_position" {
  type = number
  default = 23
}

variable "info_position" {
  type = number
  default = 18
}

variable "registration_position" {
  type = number
  default = 11
}

variable "archived" {
  description = "Indicates whether the season is archived."
  type        = bool
  default     = false
}

variable "team_owners_position"{
  type = number
  default = 22
}
