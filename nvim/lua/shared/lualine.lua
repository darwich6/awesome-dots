return function()
  local colors = {
    bg = "#202328",
    fg = "#bbc2cf",
    magenta = "#c678dd",
    blue = "#51afef",
  }
  local function git_diff()
    local status = vim.b.gitsigns_status_dict
    if status then
      return { added = status.added, modified = status.changed, removed = status.removed }
    end
  end

  require("lualine").setup({
    options = {
      component_separators = "",
      section_separators = "",
      theme = { normal = { c = { fg = colors.fg, bg = colors.bg } } },
    },
    sections = {
      lualine_a = {},
      lualine_b = {},
      lualine_y = {},
      lualine_z = {},
      lualine_c = {
        {
          function()
            return "▊"
          end,
          color = { fg = colors.blue },
          padding = { left = 0 },
        },
        { "filename", color = { fg = colors.magenta, gui = "bold" } },
        "location",
        "progress",
        { "diagnostics", sources = { "nvim_diagnostic" } },
      },
      lualine_x = { "encoding", "filetype", "branch", { "diff", source = git_diff } },
    },
  })
end
