-- 从 .vimrc 迁移过来的自定义命令。

-- .vimrc: command! -nargs=0 Gcmake :call s:generate_compile_commands()
vim.api.nvim_create_user_command('Gcmake', function()
    if vim.fn.empty(vim.fn.glob('CMakeLists.txt')) == 1 then
        vim.notify("Can't find CMakeLists.txt", vim.log.levels.WARN)
        return
    end
    vim.cmd('!cmake -DCMAKE_BUILD_TYPE=debug -DCMAKE_EXPORT_COMPILE_COMMANDS=1 -S . -B .vscode')
end, { desc = 'Generate compile_commands.json into .vscode (coc :Gcmake)' })

-- .vimrc: command! -nargs=? Fold :call CocAction('fold', <f-args>)
-- Neovim 使用内置折叠机制，这里退化为切换光标所在折叠。
vim.api.nvim_create_user_command('Fold', function()
    vim.cmd('normal! za')
end, { desc = 'Toggle fold under cursor (coc :Fold equivalent)' })

-- .vimrc: command! -nargs=0 OR :call CocActionAsync('runCommand','editor.action.organizeImport')
vim.api.nvim_create_user_command('OR', function()
    local options = { context = { only = { 'source.organizeImports' } }, apply = true }
    if not pcall(vim.lsp.buf.code_action, options) then
        -- 旧版本 Neovim 不支持 apply，退回交互式选择。
        vim.lsp.buf.code_action({ context = { only = { 'source.organizeImports' } } })
    end
end, { desc = 'Organize imports (coc :OR equivalent)' })

-- .vimrc: command! -nargs=0 Format 与 command! -nargs=0 Prettier
local function with_conform(callback)
    local ok, conform = pcall(require, 'conform')
    if not ok then
        vim.notify('conform.nvim is not available yet', vim.log.levels.WARN)
        return
    end
    callback(conform)
end

vim.api.nvim_create_user_command('Format', function()
    with_conform(function(conform)
        conform.format({ async = true, lsp_format = 'fallback' })
    end)
end, { desc = 'Format current buffer (coc :Format equivalent)' })

vim.api.nvim_create_user_command('Prettier', function()
    with_conform(function(conform)
        conform.format({ async = true, formatters = { 'prettier' } })
    end)
end, { desc = 'Format with prettier (coc :Prettier equivalent)' })
