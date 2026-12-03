-- fatih/vim-go 的 Neovim 对应实现。
-- 注意：本机没有 Go 工具链，因此这里不触发 go.nvim 的二进制安装；
-- 安装 Go 后执行 :GoInstallBinaries 即可补齐 gopls/goimports 等工具。
return {
    {
        'ray-x/go.nvim',
        dependencies = { 'ray-x/guihua.lua' },
        ft = { 'go', 'gomod', 'gosum', 'gotmpl' },
        config = function()
            require('go').setup({
                gofmt = 'gofmt',
                -- gopls 由 mason/nvim-lspconfig 管理，避免同一缓冲区起两个客户端。
                lsp_cfg = false,
                lsp_keymaps = false,
            })
        end,
    },
}
