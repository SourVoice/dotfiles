-- Vim 侧杂项插件在 Neovim 下的对应实现。
return {
    -- .vimrc: Plug 'wakatime/vim-wakatime'
    -- 该插件本身同时支持 Vim 与 Neovim，直接复用，用 VeryLazy 延迟加载。
    --
    -- 本机 Python 的 SSL 证书校验失败（缺少 CA 包），而插件默认会在启动时用
    -- Python 自动更新 wakatime-cli，导致每次启动都打印一长串 SSL 报错甚至卡退出。
    -- 这里阻止插件自带的自动初始化，改为显式指定本地已有的 CLI，从而关闭自动更新。
    {
        'wakatime/vim-wakatime',
        event = 'VeryLazy',
        init = function()
            -- 阻止 plugin/wakatime.vim 在加载时自动调用 require('wakatime').setup()
            -- （否则会先按默认配置触发 Python 自动更新，再执行下面的 config 就晚了）。
            vim.g.loaded_wakatime = 1
        end,
        config = function()
            local opts = { plugin_name = 'wakatime.nvim' }
            local cli = vim.fn.expand('~/.wakatime/wakatime-cli-windows-amd64.exe')
            if vim.fn.executable(cli) == 1 then
                opts.cli_path = cli
            end
            require('wakatime').setup(opts)
        end,
    },
}
