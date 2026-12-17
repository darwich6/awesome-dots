return {
  "goolord/alpha-nvim",
  -- Register Alpha's own VimEnter hook directly on dashboard launches.
  lazy = vim.fn.argc() > 0,
  cmd = { "Alpha", "AlphaRedraw", "AlphaRemap" },
  config = require("shared.alpha"),
}
