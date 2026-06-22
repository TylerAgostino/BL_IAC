# ── Season category ────────────────────────────────────────────────────────────
# Hidden from @everyone — all child channels inherit this baseline restriction.
# Permission overwrites are defined in permissions.tf.

resource "discord_category_channel" "season" {
  name      = var.archived ?  "ARCH - S${var.season_num}" : "Season ${var.season_num}"
  server_id = var.guild_id
  position  = var.category_position
}

# ── #registration ──────────────────────────────────────────────────────────────
# Locked to admins only on creation. Open it up manually (or via a registration
# bot workflow) once the season is ready to go live.

# resource "discord_text_channel" "registration" {
#   name      = "📝・${local.season_prefix}-registration"
#   server_id = var.guild_id
#   category  = discord_category_channel.season.id
#   position  = var.registration_position
#   sync_perms_with_category = false
# }

# ── Forum info channel ─────────────────────────────────────────────────────────
# Holds standing forum posts (Standings, Team Rosters & Pro/Am List, Replays).
# NOTE: The Lucky3028 Discord provider does not support creating forum threads
# (posts). The channel itself is created here, but the individual posts inside
# it must be created separately — either via setup_season.py or manually.

resource "discord_forum_channel" "info" {
  name      = "📜・${local.season_prefix}-info"
  server_id = var.guild_id
  category  = discord_category_channel.season.id
  position  = var.info_position
  sync_perms_with_category = false
}
