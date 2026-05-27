local map = vim.keymap.set

map("n", "<C-s>", "<cmd>w<cr>", { desc = "Save file" })
map("i", "<C-s>", "<Esc><cmd>w<cr>a", { desc = "Save file" })
map("n", "U",     "<C-r>", { desc = "Redo" })
map("n", "q",     "<Nop>")
map("n", "Q",     "<Nop>")
map("n", "<leader>qq", "<cmd>qa<cr>", { desc = "Quit all" })

map("n", "<A-j>", "<cmd>m .+1<cr>==",         { desc = "Move line down" })
map("n", "<A-k>", "<cmd>m .-2<cr>==",         { desc = "Move line up" })
map("v", "<A-j>", ":m '>+1<cr>gv=gv",         { desc = "Move selection down" })
map("v", "<A-k>", ":m '<-2<cr>gv=gv",         { desc = "Move selection up" })

map("n", "<C-h>", "<C-w>h", { desc = "Go left window" })
map("n", "<C-j>", "<C-w>j", { desc = "Go down window" })
map("n", "<C-k>", "<C-w>k", { desc = "Go up window" })
map("n", "<C-l>", "<C-w>l", { desc = "Go right window" })

map("n", "<C-Up>",    "<cmd>resize +2<cr>")
map("n", "<C-Down>",  "<cmd>resize -2<cr>")
map("n", "<C-Left>",  "<cmd>vertical resize -2<cr>")
map("n", "<C-Right>", "<cmd>vertical resize +2<cr>")

map("n", "<Tab>",   "<cmd>BufferLineCycleNext<cr>", { desc = "Next buffer" })
map("n", "<S-Tab>", "<cmd>BufferLineCyclePrev<cr>", { desc = "Prev buffer" })
map("n", "<leader>bd", "<cmd>bdelete<cr>", { desc = "Delete buffer" })

map("v", "<", "<gv")
map("v", ">", ">gv")
map("v", "p", '"_dP')
map("n", "x", '"_x')
map("n", "X", '"_X')

map("n", "<Esc>", "<cmd>nohlsearch<cr>")

map("n", "<leader>ff", "<cmd>Telescope find_files<cr>",  { desc = "Find files" })
map("n", "<leader>fg", "<cmd>Telescope live_grep<cr>",   { desc = "Live grep" })
map("n", "<leader>fb", "<cmd>Telescope buffers<cr>",     { desc = "Buffers" })
map("n", "<leader>fr", "<cmd>Telescope oldfiles<cr>",    { desc = "Recent files" })

map("n", "gd", "<cmd>Telescope lsp_definitions<cr>", { desc = "Goto definition" })
map("n", "gr", "<cmd>Telescope lsp_references<cr>",  { desc = "References" })
map("n", "K",  vim.lsp.buf.hover,                    { desc = "Hover doc" })
map("n", "<leader>ca", vim.lsp.buf.code_action,      { desc = "Code action" })
map("n", "<leader>cr", vim.lsp.buf.rename,           { desc = "Rename" })

map("n", "<leader>cf", function()
  require("conform").format({ async = true, lsp_fallback = true })
end, { desc = "Format" })

map("n", "<leader>gg", "<cmd>LazyGit<cr>",     { desc = "LazyGit" })
map("n", "<leader>gb", "<cmd>Gitsigns blame_line<cr>", { desc = "Git blame" })

map("n", "<leader>e", "<cmd>Neotree toggle<cr>", { desc = "Explorer" })
map("n", "<leader>o", "<cmd>Neotree focus<cr>",  { desc = "Focus Explorer" })

map("n", "<C-\\>", "<cmd>ToggleTerm<cr>", { desc = "Terminal" })
map("t", "<C-\\>", "<cmd>ToggleTerm<cr>", { desc = "Terminal" })
map("t", "<Esc>",  "<C-\\><C-n>",         { desc = "Exit terminal mode" })
map("n", "<leader>tv", "<cmd>ToggleTerm direction=vertical<cr>",  { desc = "Terminal (v)" })
map("n", "<leader>tf", "<cmd>ToggleTerm direction=float<cr>",     { desc = "Terminal (float)" })

map("n", "<leader>wv", "<cmd>vsplit<cr>", { desc = "Split vertical" })
map("n", "<leader>ws", "<cmd>split<cr>",  { desc = "Split horizontal" })

map("n", "<leader>l", "<cmd>Lazy<cr>",       { desc = "Lazy" })
map("n", "<leader>L", "<cmd>LazyUpdate<cr>", { desc = "LazyUpdate" })

vim.keymap.set("n", "<leader>rb", function()
  require("toggleterm").exec("cd " .. vim.fn.getcwd() .. " && ./gradlew bootRun")
end, { desc = "Run Spring Boot App" })
