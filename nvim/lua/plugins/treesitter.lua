return {
  {
    "nvim-treesitter/nvim-treesitter",
    build = ":TSUpdate",
    dependencies = {
      "nvim-treesitter/nvim-treesitter-textobjects",
      "nvim-treesitter/nvim-treesitter-context",
      "windwp/nvim-ts-autotag",
    },
    config = function()
      local has_lua_parser = pcall(vim.treesitter.query.parse, "lua", "(comment)")
      if not has_lua_parser then
        vim.cmd("TSInstallSync lua")
        vim.cmd("TSInstallSync vim")
        vim.cmd("TSInstallSync markdown")
      end

      local ok, ts = pcall(require, "nvim-treesitter.configs")
      if not ok then return end

      ts.setup({
        ensure_installed = {
          "lua", "python", "javascript", "typescript",
          "tsx", "html", "css", "json", "yaml",
          "bash", "go", "rust", "c", "cpp",
          "markdown", "markdown_inline", "vim",
          "regex", "dockerfile", "gitignore",
          "java", "vue",
        },
        auto_install = true,
        highlight = {
          enable = true,
          additional_vim_regex_highlighting = true,
        },
        indent    = { enable = true },
        autotag   = { enable = true },
        textobjects = {
          select = {
            enable = true,
            lookahead = true,
            keymaps = {
              ["af"] = "@function.outer",
              ["if"] = "@function.inner",
              ["ac"] = "@class.outer",
              ["ic"] = "@class.inner",
              ["aa"] = "@parameter.outer",
              ["ia"] = "@parameter.inner",
            },
          },
          move = {
            enable = true,
            set_jumps = true,
            goto_next_start     = { ["]f"] = "@function.outer", ["]c"] = "@class.outer" },
            goto_previous_start = { ["[f"] = "@function.outer", ["[c"] = "@class.outer" },
          },
          swap = {
            enable = true,
            swap_next     = { ["<leader>a"] = "@parameter.inner" },
            swap_previous = { ["<leader>A"] = "@parameter.inner" },
          },
        },
      })

      local ok_ctx, ctx = pcall(require, "treesitter-context")
      if ok_ctx then
        ctx.setup({ max_lines = 3 })
      end
    end,
  },
}
