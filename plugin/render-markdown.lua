MiniMisc.safely('filetype:markdown,rmd,quarto,vimwiki', function()
    vim.pack.add({
        'https://github.com/nvim-treesitter/nvim-treesitter',
        'https://github.com/nvim-mini/mini.icons',        -- if you use standalone mini plugins
        'https://github.com/MeanderingProgrammer/render-markdown.nvim',
    })

    require('render-markdown').setup({}) -- only mandatory if you want to set custom options

    vim.pack.add({
        "https://github.com/3rd/image.nvim",
        "https://github.com/3rd/diagram.nvim",
    })

    require("image").setup({
        backend = "kitty",
        processor = "magick_rock", -- 显式启用 magick_rock: luarocks --local --lua-version=5.1 install magick
        integrations = {
            markdown = {
                enabled = true,
                clear_in_insert_mode = false,
                download_remote_images = false,
                only_render_image_at_cursor = false,
                only_render_image_at_cursor_mode = "popup", -- or "inline"
                floating_windows = false, -- if true, images will be rendered in floating markdown windows
                filetypes = { "markdown", "vimwiki", "quarto" },
            },
        },
        max_height_window_percentage = 150,
    })
    require("diagram").setup({
          integrations = {
              require("diagram.integrations.markdown"),
          },
          render_options = {
              d2 = { -- 需要安装https://github.com/d2lang/d2
                  theme_id = "200",
                  dark_theme_id = "200",
                  layout = "tala",
                  cli_args = nil,
              },
          },
    })
    vim.keymap.set('n', 'K', function () require("diagram").show_diagram_hover() end, { desc = 'Show diagram in new tab' })
end)
