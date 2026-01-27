require("custom")
require("config.lazy")
vim.keymap.set("n", "<leader>nf", ":lua require('neogen').generate()<CR>")
vim.opt.termguicolors = false 
vim.wo.number = true
vim.opt.wildmode = longest,list,full
vim.opt.wildmenu = true
