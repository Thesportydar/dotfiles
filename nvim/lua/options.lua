require "nvchad.options"

-- add yours here!

local o = vim.o
o.cursorlineopt ='both' -- to enable cursorline!
o.tabstop = 4
o.shiftwidth = 4
o.expandtab = true
o.ruler = true
o.autoindent = true
o.cc = "80,88,100"
o.cursorline = true
o.relativenumber = true
o.listchars = "tab:>-,trail:~,extends:>,precedes:<,nbsp:+,space:·,eol:↲"
o.list = true
vim.cmd([[
  match ExtraWhitespace /\s\+$/
]])
vim.api.nvim_set_hl(0, "ExtraWhitespace", { bg = "#aa4444" })
