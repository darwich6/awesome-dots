-- Core dependencies and utilities
return {
  { "nvim-lua/plenary.nvim", lazy = true },
  { "MunifTanjim/nui.nvim", lazy = true },
  { "nvim-tree/nvim-web-devicons", lazy = true },
  {
    "lambdalisue/vim-suda",
    cmd = { "SudaRead", "SudaWrite" },
    init = function()
      require("shared.suda")(function()
        require("lazy").load({ plugins = { "vim-suda" } })
      end)
    end,
  },
}
