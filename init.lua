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

-- 事件监听hook需要在触发事件(vim.pack.add)前注册
vim.api.nvim_create_autocmd('PackChanged', { callback = function(ev)
    local name, kind = ev.data.spec.name, ev.data.kind
    if name == 'nvim-treesitter' and kind == 'update' then
        if not ev.data.active then vim.cmd.packadd('nvim-treesitter') end
        vim.cmd('TSUpdate')
    end
end })

vim.pack.add({
    'https://github.com/nvim-mini/mini.misc',
    'https://github.com/nvim-treesitter/nvim-treesitter',
    'https://github.com/neovim/nvim-lspconfig',
})

require('mini.misc').setup()
require('nvim-treesitter').install({ 'rust', 'javascript', 'go', 'java', 'lua', 'markdown', 'python' })
vim.lsp.enable({ 'gopls', 'rust_analyzer', 'pyrefly' })
