return {
    -- vim-gitgutter 的 Neovim 对应实现
    {
        'lewis6991/gitsigns.nvim',
        dependencies = { 'nvim-lua/plenary.nvim' },
        config = function()
            require('gitsigns').setup({
                -- .vimrc 中 g:gitgutter_sign_* 的自定义符号
                signs = {
                    add = { text = '▎' },
                    change = { text = '░' },
                    delete = { text = '▏' },
                    topdelete = { text = '▔' },
                    changedelete = { text = '▒' },
                    untracked = { text = '▎' },
                },
                signcolumn = true,
                sign_priority = 6,
                update_debounce = 100,
                current_line_blame = false,
            })

            -- .vimrc 中 g:gitgutter_map_keys = 0 并显式定义了全局映射，
            -- 这里保持同样的全局映射；在非 Git 缓冲区里调用会静默忽略。
            local keys = require('custom_keys')
            local function hunk_command(name)
                return function()
                    local ok, gitsigns = pcall(require, 'gitsigns')
                    if not ok then
                        return
                    end
                    local command = gitsigns[name]
                    if type(command) == 'function' then
                        pcall(command)
                    end
                end
            end

            local map = vim.keymap.set
            map('n', keys.git_prev_hunk, hunk_command('prev_hunk'), { silent = true, desc = 'Previous hunk' })
            map('n', keys.git_next_hunk, hunk_command('next_hunk'), { silent = true, desc = 'Next hunk' })
            map('n', keys.git_preview_hunk, hunk_command('preview_hunk'), { silent = true, desc = 'Preview hunk' })
        end,
    },

    { 'sindrets/diffview.nvim', dependencies = { 'nvim-lua/plenary.nvim' } },

    -- .vimrc: Plug 'tpope/vim-fugitive'
    -- 该插件同时支持 Vim 与 Neovim，配合 <space>g 打开 git status 缓冲区。
    {
        'tpope/vim-fugitive',
        cmd = { 'Git', 'G', 'Gdiffsplit', 'Ggrep', 'Gclog', 'Gread', 'Gvdiffsplit', 'Gwrite' },
    },
}
