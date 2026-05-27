return {
  {
    "folke/snacks.nvim",
    priority = 1000,
    lazy = false,
    opts = {
      bigfile = { enabled = true },
      dashboard = {
        enabled = true,
        sections = {
          { section = "header" },
          { section = "keys", gap = 1, padding = 1 },
          { section = "startup", padding = 1 },
        },
        formats = {
          key = function(item)
            return { { item.key, "Special" }, { " " .. item.desc } }
          end,
        },
      },
      indent = { enabled = true, char = "│" },
      input = { enabled = true },
      notifier = {
        enabled = true,
        timeout = 3000,
      },
      picker = {
        enabled = true,
        sources = {
          explorer = { auto_close = true },
        },
        layouts = {
          default = {
            layout = {
              backdrop = false,
              width = 0.8,
              min_width = 80,
              height = 0.8,
              min_height = 30,
            },
          },
        },
      },
      quickfile = { enabled = true },
      scroll = { enabled = true },
      statuscolumn = { enabled = true },
      words = { enabled = true },
      zen = { enabled = true },
    },
    keys = {
      { "<leader>.", function() Snacks.scratch() end, desc = "Scratch buffer" },
      { "<leader>n", function() Snacks.notifier.show_history() end, desc = "Notification history" },
      { "<leader>z", function() Snacks.zen() end, desc = "Zen mode" },
    },
  },
}
