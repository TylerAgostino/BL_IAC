
# ── #team-owners ───────────────────────────────────────────────────────────────
# Visible to anyone holding the "Season N Team Owners" role, allowing registered
# team owners to coordinate before and during the draft.

resource "discord_text_channel" "team_owners" {
  name                     = "👑・${local.season_prefix}-team-owners"
  server_id                = var.guild_id
  category                 = var.category_id
  position                 = var.position
  sync_perms_with_category = var.archived ? true : false
}
