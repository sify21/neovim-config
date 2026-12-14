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

-- 将本地 LuaRocks (Lua 5.1) 路径添加到 Neovim 搜索路径中
local home = vim.fn.expand("$HOME")
package.path = package.path .. ";" .. home .. "/.luarocks/share/lua/5.1/?.lua"
package.path = package.path .. ";" .. home .. "/.luarocks/share/lua/5.1/?/init.lua"
package.cpath = package.cpath .. ";" .. home .. "/.luarocks/lib/lua/5.1/?.so"

-- 使用MiniMisc.safely懒加载 https://nvim-mini.org/mini.nvim/doc/mini-misc.html#minimisc.safely
vim.pack.add({ 'https://github.com/nvim-mini/mini.misc' })
require('mini.misc').setup() -- create global Lua table MiniMisc for scripting or manually (with :lua MiniMisc.*)
