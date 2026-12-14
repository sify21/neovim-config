vim.keymap.set("n", "K", function()
    require("diagram").show_diagram_hover()
end, { buffer = true, desc = "Show diagram in new tab" }) -- 仅在当前buffer生效
