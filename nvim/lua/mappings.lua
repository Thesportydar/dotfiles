require "nvchad.mappings"

-- add yours here

local map = vim.keymap.set

map("n", ";", ":", { desc = "CMD enter command mode" })
map("i", "jk", "<ESC>")

-- map({ "n", "i", "v" }, "<C-s>", "<cmd> w <cr>")
map("n", "cp", "<cmd> Copilot panel <cr>", { desc = "Copilot panel" })

-- unmap h for hop
vim.schedule(function()
  vim.keymap.del("n", "<leader>h")
end)
map("n", "<leader>tt", function()
  require("nvchad.term").toggle { pos = "sp" }
end, { desc = "terminal horizontal" })
map("n", "<leader>tv", function()
  require("nvchad.term").toggle { pos = "vert" }
end, { desc = "terminal vertical" })

-- tmux nav
local function navigate(direction, tmux_direction)
  print("navigate:", direction, tmux_direction)

  local before = vim.api.nvim_get_current_win()

  vim.cmd("wincmd " .. direction)

  local after = vim.api.nvim_get_current_win()

  print("windows:", before, after)

  if before == after then
    print("LLAMANDO A TMUX")

    vim.fn.system({
      "tmux",
      "select-pane",
      "-" .. tmux_direction,
    })
  end
end

map("n", "<C-h>", function()
  navigate("h", "L")
end)

map("n", "<C-j>", function()
  navigate("j", "D")
end)

map("n", "<C-k>", function()
  navigate("k", "U")
end)

map("n", "<C-l>", function()
  navigate("l", "R")
end)
