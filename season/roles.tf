# ── Season N Drivers role ──────────────────────────────────────────────────────
# Granted to participants via the #registration workflow after sign-up.

resource "discord_role" "season_drivers" {
  count      = var.archived ? 0 : 1
  server_id   = var.guild_id
  name        = "Season ${var.season_num} Drivers"
  mentionable = true
  color = local.season_role_color
  position = var.drivers_role_position
  permissions = 2222085186637377
}
