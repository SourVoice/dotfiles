-- vim-easy-align 的 Neovim 对应实现。
-- 保留 .vimrc 中的 ga 触发方式，gA 带实时预览。
return {
    {
        'echasnovski/mini.align',
        version = false,
        config = function()
            require('mini.align').setup({
                mappings = {
                    start = 'ga',
                    start_with_preview = 'gA',
                },
            })
        end,
    },
}
