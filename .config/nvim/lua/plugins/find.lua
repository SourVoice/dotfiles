return {
    {
        'nvim-telescope/telescope.nvim',
        dependencies = { 'nvim-lua/plenary.nvim' },
        config = function()
            local action_state = require('telescope.actions.state')
            local function resize_picker(prompt_bufnr, dimension, amount)
                local picker = action_state.get_current_picker(prompt_bufnr)
                local minimum = dimension == 'width' and 0.4 or 0.3
                picker.layout_config[dimension] = math.max(minimum, math.min(1,
                    picker.layout_config[dimension] + amount))
                picker:full_layout()
            end

            require('telescope').setup({
                defaults = {
                    layout_config = {
                        width = 0.9,
                        height = 0.85,
                    },
                    mappings = {
                        i = {
                            ['<C-Up>'] = function(prompt_bufnr)
                                resize_picker(prompt_bufnr, 'height', 0.05)
                            end,
                            ['<C-Down>'] = function(prompt_bufnr)
                                resize_picker(prompt_bufnr, 'height', -0.05)
                            end,
                            ['<C-Right>'] = function(prompt_bufnr)
                                resize_picker(prompt_bufnr, 'width', 0.05)
                            end,
                            ['<C-Left>'] = function(prompt_bufnr)
                                resize_picker(prompt_bufnr, 'width', -0.05)
                            end,
                        },
                        n = {
                            ['<C-Up>'] = function(prompt_bufnr)
                                resize_picker(prompt_bufnr, 'height', 0.05)
                            end,
                            ['<C-Down>'] = function(prompt_bufnr)
                                resize_picker(prompt_bufnr, 'height', -0.05)
                            end,
                            ['<C-Right>'] = function(prompt_bufnr)
                                resize_picker(prompt_bufnr, 'width', 0.05)
                            end,
                            ['<C-Left>'] = function(prompt_bufnr)
                                resize_picker(prompt_bufnr, 'width', -0.05)
                            end,
                        },
                    },
                },
            })

            local keys = require("custom_keys")
            local builtin = require('telescope.builtin')
            local map = vim.keymap.set

            local function bind(lhs, picker, desc)
                map('n', lhs, picker, { noremap = true, silent = true, desc = desc })
            end

            -- VSCode 风格的快速打开：Ctrl-P，以及 ,f
            bind(keys.quick_open, builtin.find_files, 'Quick open files (VSCode style)')
            bind(keys.find_files, builtin.find_files, 'Find files')

            -- fzf 式模糊检索：全文 / 光标下单词 / 缓冲区 / 符号
            bind(keys.live_grep, builtin.live_grep, 'Live grep')
            bind(keys.search_cursor, builtin.grep_string, 'Grep word under cursor')
            bind(keys.find_buffer, builtin.buffers, 'Buffers')
            bind(keys.find_document_symbols, builtin.lsp_document_symbols, 'Document symbols')
            bind(keys.find_workspace_symbols, builtin.lsp_dynamic_workspace_symbols, 'Workspace symbols')

            -- 类 VSCode 的「快捷键 / 命令」面板：列出全部可用按键与命令，可模糊搜索并回车执行
            bind(keys.keymap_palette, builtin.keymaps, 'Keymaps palette')
            bind(keys.command_palette, builtin.commands, 'Commands palette')
        end,
    },
}
