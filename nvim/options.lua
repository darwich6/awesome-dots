local g = vim.g     -- a table to access global variables
local opt = vim.opt -- to set options
local api = vim.api

g.mapleader = ","
g.maplocalleader = " "

opt.signcolumn = "number"
opt.updatetime = 300
opt.cmdheight = 2

-- base nvim config
opt.expandtab = true   -- Use spaces instead of tabs
opt.ignorecase = true  -- Ignore case
opt.number = true      -- Show line numbers
opt.scrolloff = 4      -- Lines of context
opt.shiftround = true  -- Round indent
opt.sidescrolloff = 8  -- Columns of context
opt.smartcase = true   -- Do not ignore case with capitals
opt.smartindent = true -- Insert indents automatically
opt.splitbelow = true  -- Put new windows below current
opt.splitright = true  -- Put new windows right of current
opt.tabstop = 2        -- Number of spaces tabs count for
opt.softtabstop = 2    -- Soft tab stop
opt.shiftwidth = 2
opt.relativenumber = true     -- relative line numbers
opt.termguicolors = true      -- True color support
opt.clipboard = "unnamedplus" -- set clipboard to yank
opt.cursorline = true

opt.wrap = false     -- Disable line wrap
opt.mouse = "a"      -- make mouse usable
opt.laststatus = 3   -- keep buffer open
opt.shell = "zsh"    -- use zsh shell
opt.spellsuggest = "best,9"
opt.undofile = true  -- Unlimited undos!!!

opt.colorcolumn = "80"

vim.filetype.add({ extension = { mdx = "mdx" } })

local terminal_group = api.nvim_create_augroup("terminal_job", { clear = true })
api.nvim_create_autocmd("TermOpen", {
  group = terminal_group,
  callback = function(ev)
    vim.keymap.set("t", "<Esc>", [[<C-\><C-n>]], { buffer = ev.buf })
    vim.opt_local.listchars = ""
    vim.opt_local.number = false
    vim.opt_local.relativenumber = false
    vim.opt_local.cursorline = false
    vim.cmd.startinsert()
  end,
})
api.nvim_create_autocmd("BufLeave", {
  group = terminal_group,
  pattern = "term://*",
  command = "stopinsert",
})
