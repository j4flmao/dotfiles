return {
  {
    "kylechui/nvim-surround",
    event = "VeryLazy",
    opts = {},
  },

  {
    "folke/ts-comments.nvim",
    event = "VeryLazy",
    opts = {},
  },

  {
    "mbbill/undotree",
    cmd = "UndotreeToggle",
    keys = {
      { "<leader>u", "<cmd>UndotreeToggle<cr>", desc = "Undo tree" },
    },
  },

  {
    "folke/flash.nvim",
    event = "VeryLazy",
    keys = {
      { "s",     mode = { "n", "x", "o" }, function() require("flash").jump() end,        desc = "Flash" },
      { "S",     mode = { "n", "x", "o" }, function() require("flash").treesitter() end,  desc = "Flash Treesitter" },
      { "r",     mode = "o",               function() require("flash").remote() end,       desc = "Remote Flash" },
      { "R",     mode = { "o", "x" },      function() require("flash").treesitter_search() end, desc = "Treesitter Search" },
      { "<C-s>", mode = { "i", "x", "n" }, function() require("flash").toggle() end,      desc = "Toggle Flash Search" },
    },
    opts = {
      label = { after = { 0, 0 }, before = { 0, 0 } },
      search = { multi_window = true, forward = true, wrap = false },
      jump = { autojump = false, history = true, register = true, nohlsearch = true },
      highlight = { backdrop = true, matches = true, priority = 5000 },
    },
  },

  {
    "echasnovski/mini.nvim",
    event = "VeryLazy",
    config = function()
      require("mini.ai").setup()
      require("mini.align").setup()
      require("mini.bufremove").setup()
      require("mini.move").setup()
    end,
  },

  {
    "akinsho/toggleterm.nvim",
    cmd = "ToggleTerm",
    keys = {
      { "<C-\\>",  "<cmd>ToggleTerm<cr>",                        desc = "Terminal" },
      { "<leader>tv", "<cmd>ToggleTerm direction=vertical<cr>",  desc = "Terminal (v)" },
      { "<leader>tf", "<cmd>ToggleTerm direction=float<cr>",     desc = "Terminal (float)" },
    },
    opts = {
      size = function(term)
        if term.direction == "horizontal" then return 15
        elseif term.direction == "vertical" then return 50
        end
      end,
      float_opts = { border = "curved" },
      open_mapping = [[<C-\>]],
      start_in_insert = true,
      shade_terminals = true,
      persist_size = true,
    },
  },

  {
    "tpope/vim-dispatch",
    cmd = { "Dispatch", "Make", "Start" },
  },

  {
    "tpope/vim-repeat",
    event = "VeryLazy",
  },

  {
    "folke/persistence.nvim",
    event = "BufReadPre",
    opts = {},
    keys = {
      { "<leader>qs", function() require("persistence").load() end,            desc = "Restore session" },
      { "<leader>ql", function() require("persistence").load({ last = true }) end, desc = "Restore last session" },
      { "<leader>qd", function() require("persistence").stop() end,            desc = "Don't save session" },
    },
  },
}
