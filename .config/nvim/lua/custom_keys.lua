-- 
-- You can edit the default settings of the shortcut keys here
--
return {
    -- The default '<leader>' is the space.
    leader              = ",",

    -- Use the shortcut to switch/jump window.
    jump_left_window    = "<space>h", 
    jump_right_window   = "<space>l",
    jump_up_window      = "<space>k",
    jump_down_window    = "<space>j",

    -- View other usage of the plugin: https://github.com/akinsho/bufferline.nvim
    -- Use the shortcut to pick a buffer tab (BufferLinePick，按编号跳转).
    pick_buffer         = "<leader>B",

    -- View other usage of the plugin: https://github.com/nvim-neo-tree/neo-tree.nvim
    -- Use the shortcut to open or close file explorer.
    file_explorer       = "<F9>",
    -- Use the shortcut to open or close git status on a float window.
    git_status          = "<F8>",

    -- View other usage of the plugin: https://github.com/stevearc/aerial.nvim
    -- Use the shortcut to open or close the outline, it need to call the lsp server.
    outline             = "<F7>",

    -- View other usage of the plugin: https://github.com/akinsho/toggleterm.nvim
    -- Use the shortcut to open or close the terminal.
    terminal            = "<A-j>",

    -- View other usage of the plugin: https://github.com/Shatur/neovim-session-manager
    -- Use the shortcut to switch a session.
    switch_session      = "<leader>ss",

    -- View other usage of the plugin: https://github.com/nvim-telescope/telescope.nvim
    -- fzf 式模糊检索：<C-p> 与 ,f 都是“快速打开文件”，,g 是全文检索。
    quick_open          = "<C-p>",
    find_files          = "<leader>f",
    live_grep           = "<leader>g",
    search_cursor       = "<leader>w",
    find_buffer         = "<leader>b",
    find_document_symbols = "<leader>S",
    find_workspace_symbols = "<leader>W",
    -- 按键 / 命令面板：Telescope 列出全部可用快捷键与命令（VSCode 风格）
    keymap_palette      = "<leader>?",
    command_palette     = "<leader>;",
    -- Use the to close telescope window. <C-c> is the default setting, can't edit it here.
    -- close_telescope  = "<C-c>",

    -- View other usage of the plugin: https://github.com/sindrets/diffview.nvim
    -- Use the shortcut to open 'git diff'.
    diff_open           = "<leader>df",
    -- Use the shortcut to close 'git diff'.
    diff_close          = "<leader>dc",

    -- View other usage of the plugin: https://github.com/mrjones2014/smart-splits.nvim
    -- Match Vim: h widens and l narrows the current split.
    resize_left         = "<leader>l",
    resize_down         = "<leader>j",
    resize_up           = "<leader>k",
    resize_right        = "<leader>h",

    -- View other usage of the plugin: https://github.com/neovim/nvim-lspconfig
    -- Goto
    goto_definition     = "gd",
    goto_references     = "gr",
    goto_declaration    = "gD",
    goto_impl           = "gi",
    -- goto_back           = "<C-o>",
    -- Use the shortcut to rename the code symbols.
    lsp_rename          = "<leader>rn",
    -- Use the shortcut to format your codes.
    format              = "<leader>cf",
    -- Use the shortcut to format the selected text (coc format-selected).
    format_selection    = "<leader>f",

    -- Comment.nvim (nerdcommenter in .vimrc).
    -- <leader>c{motion} inverts a comment, 'c{motion} adds one.
    toggle_comment      = "<leader>c",
    comment             = "'c",

    -- Diagnostics (coc diagnostics mappings in .vimrc).
    diagnostics_list    = "<leader>d",
    diagnostics_prev    = "<leader>-",
    diagnostics_next    = "<leader>=",
    fix_current         = "<leader>qf",

    -- Git hunk actions (vim-gitgutter in .vimrc)。
    -- 为让 <leader>g 直接做全文检索、不占用 <leader>g* 前缀，改用 ]h / [h / gh。
    git_preview_hunk    = "gh",
    git_prev_hunk       = "[h",
    git_next_hunk       = "]h",
    -- Git status buffer (coc gstatus in .vimrc, now vim-fugitive).
    git_status_line     = "<space>g",

    -- Jump anywhere with labels (vim-easymotion in .vimrc).
    jump_labels         = "<leader><leader>",
}
