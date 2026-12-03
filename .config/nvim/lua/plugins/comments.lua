-- nerdcommenter 的 Neovim 对应实现。
-- .vimrc 里用 <leader>c<movement> 反转注释、'c<movement> 添加注释。
-- Comment.nvim 的 gc 是操作符，所以只需把前缀映射到 gc：动作与计数交给 Vim 原生处理，
--   ,cj   ,c3j   ,cip   ,cG   'cj   全部可用，
-- 这样也不会向 which-key 注入几百条按键提示。
return {
    {
        'numToStr/Comment.nvim',
        dependencies = { 'nvim-treesitter/nvim-treesitter' },
        config = function()
            require('Comment').setup({
                padding = true, -- 对应 g:NERDSpaceDelims = 1
                sticky = true,
                mappings = {
                    basic = true, -- gc / gcc / gb
                    extra = true, -- gco / gcO / gcA / gci
                },
            })

            local keys = require('custom_keys')
            local map = vim.keymap.set

            -- remap 让 rhs 的 gc 走 Comment.nvim 的操作符
            map('n', keys.toggle_comment, 'gc', { remap = true, silent = true, desc = 'Toggle comment' })
            map('n', keys.comment, 'gc', { remap = true, silent = true, desc = 'Comment' })

            -- .vimrc: nmap <leader>cd <leader>cyp
            -- 复制当前行，原行注释，下面保留一份未注释的副本。
            map('n', keys.toggle_comment .. 'd', function()
                vim.cmd('normal! yy')
                require('Comment.api').toggle.linewise.current()
                vim.cmd('normal! p')
            end, { silent = true, desc = 'Duplicate line, comment the first copy' })
        end,
    },
}
