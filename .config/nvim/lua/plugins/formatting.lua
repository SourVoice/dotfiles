-- 格式化能力：coc-prettier 与 null-ls 的 Neovim 对应实现。
-- null-ls 已归档，改用仍在维护的 conform.nvim。
return {
    {
        'stevearc/conform.nvim',
        event = { 'BufWritePre' },
        cmd = { 'ConformInfo' },
        config = function()
            local conform = require('conform')

            conform.setup({
                formatters_by_ft = {
                    c = { 'clang-format' },
                    cpp = { 'clang-format' },
                    cmake = { 'cmake_format' },
                    css = { 'prettier' },
                    go = { 'gofmt' },
                    html = { 'prettier' },
                    json = { 'prettier' },
                    jsonc = { 'prettier' },
                    lua = { 'stylua' },
                    markdown = { 'prettier' },
                    rust = { 'rustfmt' },
                    scss = { 'prettier' },
                    yaml = { 'prettier' },
                },
                -- .vim/coc-settings.json:
                --   "coc.preferences.formatOnSaveFiletypes": ["json", "css", "markdown"]
                format_on_save = function(bufnr)
                    local filetype = vim.bo[bufnr].filetype
                    if vim.tbl_contains({ 'json', 'jsonc', 'css', 'markdown' }, filetype) then
                        return { timeout_ms = 2000, lsp_format = 'fallback' }
                    end
                end,
            })

            -- .vimrc: xmap <leader>f <Plug>(coc-format-selected)
            vim.keymap.set('x', require('custom_keys').format_selection, function()
                conform.format({ async = true, lsp_format = 'fallback' })
            end, { silent = true, desc = 'Format selection' })
        end,
    },

    -- 安装 conform 需要的格式化器（缺少 Node/Python 时会自动跳过）。
    {
        'zapling/mason-conform.nvim',
        dependencies = { 'stevearc/conform.nvim', 'williamboman/mason.nvim' },
        config = function()
            require('mason-conform').setup({
                ensure_installed = { 'stylua', 'prettier', 'clang-format', 'cmake-format' },
            })
        end,
    },
}
