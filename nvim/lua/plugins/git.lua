return {
  {
    "lewis6991/gitsigns.nvim",
    event = { "BufReadPre", "BufNewFile" },
    opts = {
      signs = {
        add          = { text = "|" },
        change       = { text = "|" },
        delete       = { text = "_" },
        topdelete    = { text = "‾" },
        changedelete = { text = "|" },
        untracked    = { text = "|" },
      },
      on_attach = function(bufnr)
        local gs  = package.loaded.gitsigns
        local map = function(mode, l, r, desc)
          vim.keymap.set(mode, l, r, { buffer = bufnr, desc = desc })
        end

        map("n", "]h", gs.next_hunk,     "Next hunk")
        map("n", "[h", gs.prev_hunk,     "Prev hunk")

        map("n", "<leader>hs",  gs.stage_hunk,                "Stage hunk")
        map("n", "<leader>hr",  gs.reset_hunk,                "Reset hunk")
        map("v", "<leader>hs",  function() gs.stage_hunk({ vim.fn.line("."), vim.fn.line("v") }) end)
        map("n", "<leader>gS",  gs.stage_buffer,              "Stage buffer")
        map("n", "<leader>gR",  gs.reset_buffer,              "Reset buffer")
        map("n", "<leader>gp",  gs.preview_hunk,              "Preview hunk")
        map("n", "<leader>gb",  function() gs.blame_line({ full = true }) end, "Blame line")
        map("n", "<leader>gB",  gs.toggle_current_line_blame, "Toggle blame")
        map("n", "<leader>gd",  gs.diffthis,                  "Diff this")
        map("n", "<leader>gD",  function() gs.diffthis("~") end, "Diff ~HEAD")

        map({ "o", "x" }, "ih", ":<C-u>Gitsigns select_hunk<cr>", "Select hunk")
      end,
    },
  },

  {
    "kdheepak/lazygit.nvim",
    cmd = "LazyGit",
    dependencies = { "nvim-lua/plenary.nvim" },
    keys = {
      { "<leader>gg", "<cmd>LazyGit<cr>", desc = "LazyGit" },
    },
  },

  {
    "sindrets/diffview.nvim",
    cmd = { "DiffviewOpen", "DiffviewFileHistory" },
    keys = {
      { "<leader>gv", "<cmd>DiffviewOpen<cr>",           desc = "DiffView" },
      { "<leader>gh", "<cmd>DiffviewFileHistory %<cr>",  desc = "File history" },
    },
    opts = {},
  },
}
