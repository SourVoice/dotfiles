-- UltiSnips + honza/vim-snippets 的 Neovim 对应实现。
-- .vimrc 中的 g:UltiSnipsExpandTrigger/<C-tab> 等触发器在这里映射到 LuaSnip。
return {
    {
        'L3MON4D3/LuaSnip',
        version = 'v2.*',
        dependencies = { 'rafamadriz/friendly-snippets' },
        config = function()
            -- friendly-snippets 提供 VS Code 格式的片段集，等价于 vim-snippets。
            require('luasnip.loaders.from_vscode').lazy_load()

            local luasnip = require('luasnip')

            vim.keymap.set({ 'i', 's' }, '<C-tab>', function()
                if luasnip.expand_or_locally_jumpable() then
                    luasnip.expand_or_jump()
                end
            end, { silent = true, desc = 'Snippet: expand or jump' })

            vim.keymap.set({ 'i', 's' }, '<C-z>', function()
                if luasnip.locally_jumpable(-1) then
                    luasnip.jump(-1)
                end
            end, { silent = true, desc = 'Snippet: jump back' })
        end,
    },

    -- nvim-cmp 的片段来源。旧配置里 expand 调用了并不存在的 vsnip。
    { 'saadparwaiz1/cmp_luasnip' },
}
