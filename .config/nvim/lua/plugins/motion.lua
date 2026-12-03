-- vim-easymotion 的 Neovim 对应实现。
-- .vimrc 里 easymotion 未做任何定制，使用的是默认 <leader><leader> 前缀；
-- 这里保留该前缀，但只接管这个组合，不覆盖 s/S/r/R 等内置命令。
return {
    {
        'folke/flash.nvim',
        event = 'VeryLazy',
        opts = {
            modes = {
                search = { enabled = false },
                char = { enabled = false },
                jump = { enabled = false },
            },
        },
        keys = {
            {
                require('custom_keys').jump_labels,
                function()
                    require('flash').jump()
                end,
                mode = { 'n', 'x', 'o' },
                desc = 'Jump with labels (vim-easymotion equivalent)',
            },
        },
    },
}
