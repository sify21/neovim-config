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
