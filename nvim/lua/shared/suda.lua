-- Keep the original <afile> and range for :read and :write. Replaying the
-- event against the current buffer can target a different file.
return function(load_suda)
  vim.api.nvim_create_autocmd({ "BufReadCmd", "FileReadCmd", "BufWriteCmd", "FileWriteCmd" }, {
    pattern = "suda://*",
    callback = function(ev)
      if vim.g.loaded_suda then
        return
      end
      load_suda()
      vim.fn["suda#" .. ev.event]()
    end,
  })
end
