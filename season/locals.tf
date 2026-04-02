locals {
  # ── Permission bit constants ───────────────────────────────────────────────
  # Mirrors the constants defined at the top of setup_season.py.
  view_channel         = 1024   # 1 << 10
  send_messages        = 2048   # 1 << 11
  read_message_history = 65536  # 1 << 16
  allow_read_write     = 68608  # VIEW_CHANNEL | SEND_MESSAGES | READ_MESSAGE_HISTORY
  send_in_threads      = 274877906944
  react                 = 64

  # ── Season-scoped shorthand ────────────────────────────────────────────────
  season_prefix = "s${var.season_num}"

  season_role_color = parseint(trimprefix(coalesce(var.season_role_color_hex, "#000000"), "#"), 16)
}
