-- Basic settings
require('basic')

-- Load plugins
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
    -- 不用 --filter=blob:none：部分克隆在弱网下 checkout 经常失败
    vim.fn.system({
        "git",
        "clone",
        "https://github.com/folke/lazy.nvim.git",
        "--branch=stable", -- latest stable release
        lazypath,
    })
end
vim.opt.rtp:prepend(lazypath)

vim.g.mapleader = require('custom_keys').leader
vim.g.maplocalleader = '\\'

require('lazy').setup({
    spec = {
        {import = 'plugins'},
        {import = 'languages'},
--        {import = 'my_plugins'},
    },
    ui = {
        border = 'rounded',
    },
    -- lazy.nvim 在 Windows 上默认把并发数设为 CPU 核数 × 2；弱网下几十个仓库同时克隆
    -- 很容易出现 index-pack 中断、.git 目录互相覆盖。这里改为串行并限速。
    concurrency = 1,
    git = {
        -- 关闭 --filter=blob:none 的部分克隆，避免 checkout 阶段再次联网拉取 blob 失败
        filter = false,
        throttle = {
            enabled = true,
            rate = 2,
            duration = 3000,
        },
    },
    change_detection = {
        enabled = true,
        notify = false, -- get a notification when changes are found
    },
})

-- Final settings
require('settings')
require('commands')
pcall(require, 'custom')


-- custom settings

-- use 'jj' to exit insert mode
vim.api.nvim_set_keymap('i', 'jj', '<Esc>', {noremap = true})
vim.api.nvim_exec([[
    " Open file remember history status
    if has("autocmd")
        au BufReadPost * if line("'\"") > 1 && line("'\"") <= line("$") | exe "normal! g'\"zz" | endif
    endif
]], false)

-- E/W movement mappings are defined in lua/settings.lua.



