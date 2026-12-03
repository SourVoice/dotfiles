-- coc-highlight 的 Neovim 对应实现。
-- .vimrc: autocmd CursorHold * silent call CocActionAsync('highlight')
return {
    {
        'RRethy/vim-illuminate',
        event = { 'BufReadPost', 'BufNewFile' },
        config = function()
            require('illuminate').configure({
                delay = 200,
                under_cursor = true,
                filetypes_denylist = {
                    'dashboard',
                    'lazy',
                    'mason',
                    'neo-tree',
                    'TelescopePrompt',
                },
            })
        end,
    },
}
