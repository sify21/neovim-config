vim.api.nvim_create_autocmd('PackChanged', { callback = function(ev)
    local name, kind = ev.data.spec.name, ev.data.kind
    if name == 'telescope-fzf-native.nvim' and (kind == 'install' or kind == 'update') then
        vim.system({ 'make' }, { cwd = ev.data.path }):wait()
    end
end })

vim.pack.add({
    'https://github.com/nvim-lua/plenary.nvim',
    {
        src = 'https://github.com/nvim-telescope/telescope.nvim',
        version = vim.version.range('*'), -- 只安装和更新到带有语义化版本号（SemVer）的正式发布版（Tag）
    },
    'https://github.com/nvim-telescope/telescope-fzf-native.nvim',
})

require('telescope').setup({})
require('telescope').load_extension('fzf')

local _builtin = require('telescope.builtin')
local _CallTelescope = function(input, opts)
    opts = opts or {}
    local theme = require('telescope.themes').get_dropdown(opts)
    input(theme)
end
vim.keymap.set('n', '<leader>ff', function () _CallTelescope(_builtin.find_files) end, { desc = 'Telescope find files' })
vim.keymap.set('n', '<leader>fg', function () _CallTelescope(_builtin.live_grep) end, { desc = 'Telescope live grep' })
vim.keymap.set('n', '<leader>fb', function () _CallTelescope(_builtin.buffers) end, { desc = 'Telescope buffers' })
vim.keymap.set('n', '<leader>fh', function () _CallTelescope(_builtin.help_tags) end, { desc = 'List help tags' })
vim.keymap.set('n', '<leader>fs', function () _CallTelescope(_builtin.lsp_document_symbols) end, { desc = 'List LSP document symbols' })
vim.keymap.set('n', '<leader>fr', function () _CallTelescope(_builtin.lsp_references) end, { desc = 'List LSP references' })
vim.keymap.set('n', '<leader>ft', function () _CallTelescope(_builtin.treesitter) end, { desc = 'Lists Function names, variables, ... using treesitter locals queries' })
vim.keymap.set('n', '<leader>fd', function () _CallTelescope(_builtin.diagnostics, {bufnr=0}) end, { desc = 'List Diagnostics for current buffer' })
vim.keymap.set('n', '<leader>fD', function () _CallTelescope(_builtin.diagnostics) end, { desc = 'List All Diagnostics' })
vim.keymap.set('n', '<leader>fi', function () _CallTelescope(_builtin.lsp_implementations) end, { desc = 'List LSP implementations' })
