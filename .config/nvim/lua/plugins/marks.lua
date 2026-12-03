-- vim-signature 的 Neovim 对应实现：标记的显示、跳转与管理。
return {
    {
        'chentoast/marks.nvim',
        event = 'VeryLazy',
        config = function()
            require('marks').setup({
                default_mappings = true,
                builtin_marks = { '.', '<', '>', '^' },
                sign_priority = { lower = 10, upper = 15, builtin = 5 },
            })
        end,
    },
}
