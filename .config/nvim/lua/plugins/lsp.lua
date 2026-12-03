-- LSP 与语言服务器：coc.nvim 的 Neovim 对应实现（mason + nvim-lspconfig）。
return {
    {
        'williamboman/mason.nvim',
        config = function()
            require('mason').setup({
                ui = {
                    icons = {
                        package_installed = '✓',
                        package_pending = '➜',
                        package_uninstalled = '✗',
                    },
                    border = 'rounded',
                },
            })
        end,
    },

    -- 对齐 .vimrc 中的 g:coc_global_extensions。
    -- gopls 故意不在列表里：mason 需要本机具备 Go 工具链才能安装它。
    {
        'williamboman/mason-lspconfig.nvim',
        dependencies = { 'williamboman/mason.nvim', 'neovim/nvim-lspconfig' },
        config = function()
            require('mason-lspconfig').setup({
                ensure_installed = {
                    'clangd', -- coc-clangd
                    'pyright', -- coc-pyright
                    'jsonls', -- coc-json
                    'bashls', -- coc-sh
                    'cmake', -- coc-cmake
                    'rust_analyzer', -- coc-rust-analyzer
                    'vimls', -- coc-vimlsp
                },
            })
        end,
    },

    {
        'neovim/nvim-lspconfig',
        config = function() require('plugins/lspconfig/config')() end,
    },
}
