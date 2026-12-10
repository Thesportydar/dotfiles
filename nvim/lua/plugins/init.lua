return {
  {
    "stevearc/conform.nvim",
    -- event = 'BufWritePre', -- uncomment for format on save
    opts = require "configs.conform",
  },

  -- These are some examples, uncomment them if you want to see them work!
  {
    "neovim/nvim-lspconfig",
    config = function()
      require "configs.lspconfig"
    end,
  },

  {
    "nvim-treesitter/nvim-treesitter",
    opts = {
      ensure_installed = {
        "c",
        "lua",
        "vim",
        "vimdoc",
        "cpp",
        "hcl",
        "terraform",
        "java",
        "typescript",
        "javascript",
        "python",
        "html",
        "css",
        "json",
        "yaml",
        "astro",
        "bash",
      },
    },
  },

  {
    "zbirenbaum/copilot.lua",
    event = "InsertEnter",
    config = function()
      require("copilot").setup {
        suggestion = {
          auto_trigger = true,
          keymap = {
            accept = "<C-l>",
            next = "<C-j>",
            prev = "<C-k>",
            dismiss = "<C-]>",
          },
        },
        filetypes = {
          markdown = true,
        },
      }
    end,
  },

  {
    "tpope/vim-fugitive",
    event = "VeryLazy",
  },

  {
    "lewis6991/gitsigns.nvim",
    dependencies = { "nvim-lua/plenary.nvim" },
    opts = {
      current_line_blame = false, -- Toggle with `:Gitsigns toggle_current_line_blame`
      current_line_blame_opts = {
        delay = 200,
      },
      on_attach = function(bufnr)
        local gitsigns = require "gitsigns"

        local function map(mode, l, r, opts)
          opts = opts or {}
          opts.buffer = bufnr
          vim.keymap.set(mode, l, r, opts)
        end

        -- Navigation
        map("n", "gj", function()
          if vim.wo.diff then
            vim.cmd.normal { "gj", bang = true }
          else
            gitsigns.nav_hunk "next"
          end
        end, { desc = "Next hunk" })

        map("n", "gk", function()
          if vim.wo.diff then
            vim.cmd.normal { "gk", bang = true }
          else
            gitsigns.nav_hunk "prev"
          end
        end, { desc = "Prev hunk" })

        map("n", "<leader>gs", ":Git<CR>", { desc = "Open Git fugitive" })

        -- Actions
        map("n", "<leader>h", "", { desc = "Git hunk" })

        map("n", "<leader>hs", gitsigns.stage_hunk, { desc = "Stage hunk" })
        map("v", "<leader>hs", function()
          gitsigns.stage_hunk { vim.fn.line ".", vim.fn.line "v" }
        end, { desc = "Stage hunk (visual)" })
        map("n", "<leader>hr", gitsigns.reset_hunk, { desc = "Reset hunk" })
        map("v", "<leader>hr", function()
          gitsigns.reset_hunk { vim.fn.line ".", vim.fn.line "v" }
        end, { desc = "Reset hunk (visual)" })
        map("n", "<leader>hS", gitsigns.stage_buffer, { desc = "Stage buffer" })
        map("n", "<leader>hu", gitsigns.undo_stage_hunk, { desc = "Undo stage hunk" })
        map("n", "<leader>hR", gitsigns.reset_buffer, { desc = "Reset buffer" })
        map("n", "<leader>hp", gitsigns.preview_hunk, { desc = "Preview hunk" })
        map("n", "<leader>hb", function()
          gitsigns.blame_line { full = true }
        end, { desc = "Blame line (full)" })
        map("n", "<leader>tb", gitsigns.toggle_current_line_blame, { desc = "Toggle blame" })
        map("n", "<leader>hd", gitsigns.diffthis, { desc = "Diff this" })
        map("n", "<leader>hD", function()
          gitsigns.diffthis "~"
        end, { desc = "Diff ~" })
        map("n", "<leader>td", gitsigns.toggle_deleted, { desc = "Toggle deleted" })
        -- Text object
        map({ "o", "x" }, "ih", ":<C-U>Gitsigns select_hunk<CR>", { desc = "Select hunk (text object)" })
      end,
    },
  },
  {
    "sindrets/diffview.nvim",
    dependencies = {
      "nvim-lua/plenary.nvim",
    },
    cmd = {
      "DiffviewOpen",
      "DiffviewClose",
      "DiffviewFileHistory",
      "DiffviewToggleFiles",
    },
    keys = {
      {
        "<leader>gd",
        "<cmd>DiffviewOpen<cr>",
        desc = "Git diff",
      },
      {
        "<leader>gh",
        "<cmd>DiffviewFileHistory<cr>",
        desc = "Git history",
      },
      {
        "<leader>gH",
        "<cmd>DiffviewFileHistory %<cr>",
        desc = "Git file history",
      },
      {
        "<leader>gc",
        "<cmd>DiffviewClose<cr>",
        desc = "Git diff close",
      },
    },
    opts = {
      enhanced_diff_hl = true,

      view = {
        default = {
          layout = "diff2_horizontal",
        },
        merge_tool = {
          layout = "diff3_horizontal",
        },
        file_history = {
          layout = "diff2_horizontal",
        },
      },

      file_panel = {
        listing_style = "tree",
        win_config = {
          position = "left",
          width = 35,
        },
      },

      file_history_panel = {
        log_options = {
          git = {
            single_file = {
              diff_merges = "combined",
            },
            multi_file = {
              diff_merges = "first-parent",
            },
          },
        },
      },

      hooks = {
        diff_buf_read = function()
          vim.opt_local.wrap = false
        end,
        diff_buf_win_enter = function()
          vim.opt_local.wrap = false
        end,
      },
    },
  },
  {
    "https://codeberg.org/andyg/leap.nvim",
    event = "VeryLazy",
    config = function()
      -- Jump
      vim.keymap.set({ "n", "x", "o" }, "s", "<Plug>(leap)")
      vim.keymap.set("n", "S", "<Plug>(leap-from-window)")

      -- Visit
      vim.keymap.set({ "n", "x", "o" }, "gs", "<Plug>(leap-visit)")
      vim.keymap.set({ "n", "x", "o" }, "gS", "<Plug>(leap-visit-linewise)")
      vim.keymap.set({ "x", "o" }, "ar", "<Plug>(leap-visit-text-object)")
      vim.keymap.set({ "x", "o" }, "ir", "<Plug>(leap-visit-inner-text-object)")
      vim.keymap.set("o", "rr", "<Plug>(leap-visit-line)")

      -- Automatic paste on return
      vim.api.nvim_create_autocmd("User", {
        pattern = "VisitDone",
        group = vim.api.nvim_create_augroup("Visit", {}),
        callback = function(event)
          if (event.data.mode:match "^[vV\22]" or vim.v.operator == "y") and event.data.register == '"' then
            vim.cmd "normal! p"
          end
        end,
      })

      -- Treesitter
      vim.keymap.set({ "x", "o" }, "an", function()
        require("leap.treesitter").select {
          opts = require("leap.user").with_traversal_keys("n", "N"),
        }
      end)
    end,
  },
  -- test new blink
  -- { import = "nvchad.blink.lazyspec" },

  -- {
  -- 	"nvim-treesitter/nvim-treesitter",
  -- 	opts = {
  -- 		ensure_installed = {
  -- 			"vim", "lua", "vimdoc",
  --      "html", "css"
  -- 		},
  -- 	},
  -- },
}
