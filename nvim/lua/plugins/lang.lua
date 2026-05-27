return {
  {
    "ray-x/go.nvim",
    dependencies = { "ray-x/guihua.lua" },
    config = true,
    ft = { "go", "gomod" },
  },

  {
    "vuki656/package-info.nvim",
    event = "BufRead package.json",
    config = true,
  },
}
