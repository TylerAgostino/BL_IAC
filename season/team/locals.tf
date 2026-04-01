locals {
  # ── Permission bit constants ───────────────────────────────────────────────
  # Mirrors the constants defined at the top of setup_season.py.
  view_channel         = 1024   # 1 << 10
  send_messages        = 2048   # 1 << 11
  read_message_history = 65536  # 1 << 16
  allow_read_write     = 68608  # VIEW_CHANNEL | SEND_MESSAGES | READ_MESSAGE_HISTORY

  # ── Channel-name slug per team (ordered list, index matches var.teams) ─────
  # Mirrors _slugify() from setup_season.py:
  #   1. lowercase + trim whitespace
  #   2. spaces / underscores  →  hyphens
  #   3. strip all non-alphanumeric characters (except hyphens)
  #   4. collapse runs of multiple hyphens into one
  #   5. strip any leading / trailing hyphens
  team_slug = trimsuffix(
      trimprefix(
        replace(
          replace(
            replace(lower(trimspace(var.name)), "/[\\s_]+/", "-"),
            "/[^a-z0-9-]/", ""
          ),
          "/-{2,}/", "-"
        ),
        "-"
      ),
      "-"
    )


  # ── Full channel name per team (ordered list, index matches var.teams) ─────
  # Mirrors format_channel_name() from setup_season.py:
  #   With emoji:    "🍭・snack-attack"
  #   Without emoji: "snack-attack"
  # The separator is the katakana middle dot (U+30FB).
  team_channel_name = var.emoji != "" ? "${var.emoji}・${local.team_slug}" : local.team_slug

  # ── Convert color_hex "#RRGGBB" → decimal integer for discord_role ─────────
  # discord_role.color expects a decimal integer (e.g. 16711680 for #FF0000).
  # Ordered list — index matches var.teams.
  team_color = parseint(trimprefix(coalesce(var.color_hex, "#000000"), "#"), 16)

}
