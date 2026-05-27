local opt = vim.opt

opt.number         = true
opt.relativenumber = true
opt.signcolumn     = "yes"
opt.cursorline     = true
opt.wrap           = false
opt.scrolloff      = 8
opt.sidescrolloff  = 8
opt.showmode       = false
opt.termguicolors  = true
opt.laststatus     = 3
opt.splitright     = true
opt.splitbelow     = true

opt.expandtab      = true
opt.shiftwidth     = 2
opt.tabstop        = 2
opt.smartindent    = true

opt.ignorecase     = true
opt.smartcase      = true
opt.incsearch      = true
opt.hlsearch       = false

opt.undofile       = true
opt.backup         = false
opt.writebackup    = false
opt.swapfile       = false
opt.updatetime     = 200

opt.timeoutlen     = 300
opt.redrawtime     = 10000
opt.synmaxcol      = 300

opt.completeopt    = "menu,menuone,noselect"
opt.pumheight      = 10

opt.clipboard      = "unnamedplus"
opt.mouse          = "a"
opt.fileencoding   = "utf-8"
opt.conceallevel   = 2
opt.list           = true
opt.listchars      = { tab = "-> ", trail = ".", nbsp = " " }

vim.api.nvim_create_autocmd("FileType", {
  pattern = "java",
  callback = function()
    vim.bo.shiftwidth = 4
    vim.bo.tabstop = 4
  end,
})

vim.api.nvim_create_autocmd("FileType", {
  pattern = "go",
  callback = function()
    vim.bo.expandtab = false
  end,
})
