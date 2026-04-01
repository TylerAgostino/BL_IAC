# ── Season N Drivers role ──────────────────────────────────────────────────────
# Granted to participants via the #registration workflow after sign-up.

resource "discord_role" "season_drivers" {
  server_id   = var.guild_id
  name        = "Season ${var.season_num} Drivers"
  mentionable = true
}
