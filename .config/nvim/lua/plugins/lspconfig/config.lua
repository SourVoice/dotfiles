return function()
    local keys = require('custom_keys')
    local map = vim.keymap.set

    -- nvim-cmp 需要语言服务器声明补全能力
    local capabilities = vim.lsp.protocol.make_client_capabilities()
    local ok_cmp, cmp_nvim_lsp = pcall(require, 'cmp_nvim_lsp')
    if ok_cmp then
        capabilities = cmp_nvim_lsp.default_capabilities(capabilities)
    end
    vim.lsp.config('*', { capabilities = capabilities })

    -- 与 .vim/coc-settings.json 的 languageserver 段保持一致
    vim.lsp.config('cmake', {
        init_options = { buildDirectory = 'build' },
    })
    vim.lsp.config('clangd', {
        cmd = { 'clangd', '--background-index', '--clang-tidy', '--header-insertion=iwyu' },
        init_options = { fallbackFlags = { '-std=c++17' } },
    })
    vim.lsp.config('pyright', {
        settings = {
            python = {
                analysis = {
                    autoSearchPaths = true,
                    useLibraryCodeForTypes = true,
                },
            },
        },
    })
    vim.lsp.config('rust_analyzer', {
        settings = {
            ['rust-analyzer'] = {
                -- .vim/coc-settings.json: "inlayHint.display": false
                inlayHints = { enable = false },
                check = { command = 'clippy' },
            },
        },
    })

    -- 全局诊断映射，对应 .vimrc 的 coc diagnostic 快捷键
    map('n', keys.diagnostics_list, vim.diagnostic.setloclist, { desc = 'Diagnostics list' })
    map('n', keys.diagnostics_prev, function() vim.diagnostic.jump({ count = -1 }) end, { desc = 'Previous diagnostic' })
    map('n', keys.diagnostics_next, function() vim.diagnostic.jump({ count = 1 }) end, { desc = 'Next diagnostic' })
    map('n', '<space>e', vim.diagnostic.open_float, { desc = 'Line diagnostics' })
    map('n', '<space>q', vim.diagnostic.setloclist, { desc = 'Diagnostics list' })

    -- Use LspAttach autocommand to only map the following keys
    -- after the language server attaches to the current buffer
    vim.api.nvim_create_autocmd('LspAttach', {
        group = vim.api.nvim_create_augroup('UserLspConfig', {}),
        callback = function(ev)
            -- Enable completion triggered by <c-x><c-o>
            vim.bo[ev.buf].omnifunc = 'v:lua.vim.lsp.omnifunc'

            -- .vim/coc-settings.json: "inlayHint.display": false
            if vim.lsp.inlay_hint then
                local ok = pcall(vim.lsp.inlay_hint.enable, false, { bufnr = ev.buf })
                if not ok then
                    pcall(vim.lsp.inlay_hint.enable, false, ev.buf)
                end
            end

            -- Buffer local mappings.
            local options = { buffer = ev.buf }
            map('n', keys.goto_declaration, vim.lsp.buf.declaration, options)
            map('n', keys.goto_definition, vim.lsp.buf.definition, options)
            map('n', keys.goto_references, vim.lsp.buf.references, options)
            map('n', keys.goto_impl, vim.lsp.buf.implementation, options)
            map('n', keys.lsp_rename, vim.lsp.buf.rename, options)
            map('n', keys.format, function()
                vim.lsp.buf.format({ async = true })
            end, options)
            -- .vimrc: nmap <leader>qf <Plug>(coc-fix-current)
            map('n', keys.fix_current, function()
                vim.lsp.buf.code_action({ context = { only = { 'quickfix' } }, apply = true })
            end, options)
            map('n', 'K', vim.lsp.buf.hover, options)
            map('n', '<C-k>', vim.lsp.buf.signature_help, options)
            map('n', '<space>wa', vim.lsp.buf.add_workspace_folder, options)
            map('n', '<space>wr', vim.lsp.buf.remove_workspace_folder, options)
            map('n', '<space>wl', function()
                print(vim.inspect(vim.lsp.buf.list_workspace_folders()))
            end, options)
            map('n', '<space>D', vim.lsp.buf.type_definition, options)
            map({ 'n', 'v' }, '<space>ca', vim.lsp.buf.code_action, options)
        end,
    })
end
