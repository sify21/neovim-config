vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.softtabstop = 4
vim.opt.expandtab = true
vim.opt.wrap = false
vim.opt.mousescroll = "ver:1,hor:1"

vim.api.nvim_create_autocmd('PackChanged', { callback = function(ev)
    local name, kind = ev.data.spec.name, ev.data.kind
    if name == 'nvim-treesitter' and kind == 'update' then
        if not ev.data.active then vim.cmd.packadd('nvim-treesitter') end
        vim.cmd('TSUpdate')
    end
end })

vim.pack.add({
    'https://github.com/nvim-mini/mini.misc',
    'https://github.com/neovim/nvim-lspconfig',
    'https://github.com/nvim-treesitter/nvim-treesitter',
})

require('mini.misc').setup()
require('nvim-treesitter').install({ 'rust', 'javascript', 'go', 'java', 'lua', 'markdown', 'python' })
vim.lsp.enable({ 'gopls', 'rust_analyzer', 'pyrefly' })
