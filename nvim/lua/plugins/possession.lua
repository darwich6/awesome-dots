return {
  "jedrzejboczar/possession.nvim",
  dependencies = { "nvim-lua/plenary.nvim" },
  -- Register autosave after the first frame, including immediate quits.
  event = { "VeryLazy", "VimLeavePre" },
  cmd = {
    "PossessionSave", "PossessionSaveCwd", "PossessionLoad", "PossessionLoadCwd",
    "PossessionRename", "PossessionClose", "PossessionDelete", "PossessionShow",
    "PossessionPick", "PossessionList", "PossessionListCwd", "PossessionMigrate",
  },
  opts = require("shared.possession"),
}
