vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.softtabstop = 4
vim.opt.expandtab = true
vim.opt.wrap = false
vim.opt.mousescroll = "ver:1,hor:1"

-- 禁用不需要的外部语言 Provider
vim.g.loaded_python3_provider = 0
vim.g.loaded_node_provider = 0
vim.g.loaded_ruby_provider = 0
vim.g.loaded_perl_provider = 0

vim.pack.add({ 'https://github.com/nvim-mini/mini.misc' }) -- 用于懒加载

require('mini.misc').setup() -- create global Lua table MiniMisc for scripting or manually (with :lua MiniMisc.*)
