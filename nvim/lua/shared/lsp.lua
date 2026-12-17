return function()
  local servers = { "lua_ls", "pyright", "gopls", "ts_ls", "bashls", "yamlls", "dockerls", "eslint" }
  if vim.g.awesome_dots_nix then
    -- Home Manager can run this before Blink's plugin script registers capabilities.
    vim.lsp.config("*", { capabilities = require("blink.cmp").get_lsp_capabilities() })
    table.insert(servers, "nixd")
  end
  vim.lsp.enable(servers)
  -- Show diagnostics on hover
  vim.api.nvim_create_autocmd("CursorHold", {
    callback = function()
      vim.diagnostic.open_float(nil, { focusable = false, scope = "cursor" })
    end,
  })
end
