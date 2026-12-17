return {
  "neovim/nvim-lspconfig",
  dependencies = { "saghen/blink.cmp" },
  -- Load the server stack only for filetypes served by shared.lsp.
  ft = {
    "lua", "python", "go", "gomod", "gowork", "gotmpl", "dockerfile", "bash", "sh",
    "javascript", "javascriptreact", "typescript", "typescriptreact",
    "vue", "svelte", "astro", "htmlangular",
    "yaml", "yaml.docker-compose", "yaml.gitlab", "yaml.helm-values",
  },
  config = require("shared.lsp"),
}
