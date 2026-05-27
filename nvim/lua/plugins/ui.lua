return {
  {
    "nvim-neo-tree/neo-tree.nvim",
    cmd = "Neotree",
    dependencies = {
      "MunifTanjim/nui.nvim",
      "nvim-tree/nvim-web-devicons",
    },
    keys = {
      { "<leader>e", "<cmd>Neotree toggle<cr>", desc = "Explorer" },
      { "<leader>o", "<cmd>Neotree focus<cr>",  desc = "Focus Explorer" },
    },
    opts = {
      filesystem = {
        filtered_items = { hide_dotfiles = false, never_show = { ".DS_Store" } },
        follow_current_file = { enabled = true },
        hijack_netrw_behavior = "open_current",
      },
      window = {
        width = 35,
        position = "right",
      },
    },
  },

  {
    "folke/trouble.nvim",
    cmd = "Trouble",
    keys = {
      { "<leader>xx", "<cmd>Trouble diagnostics toggle<cr>",           desc = "Diagnostics" },
      { "<leader>xX", "<cmd>Trouble diagnostics toggle filter.buf=0<cr>", desc = "Buffer diagnostics" },
      { "<leader>cs", "<cmd>Trouble symbols toggle<cr>",               desc = "Symbols" },
    },
    opts = { use_diagnostic_signs = true },
  },

  {
    "folke/todo-comments.nvim",
    cmd = { "TodoTrouble", "TodoTelescope" },
    event = "BufReadPost",
    keys = {
      { "<leader>xt", "<cmd>TodoTrouble<cr>",   desc = "TODOs (Trouble)" },
      { "<leader>ft", "<cmd>TodoTelescope<cr>", desc = "TODOs (Telescope)" },
    },
    opts = {},
  },
}
