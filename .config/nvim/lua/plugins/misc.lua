-- Vim 侧杂项插件在 Neovim 下的对应实现。
return {
    -- .vimrc: Plug 'wakatime/vim-wakatime'
    -- 该插件本身同时支持 Vim 与 Neovim，直接复用。
    -- 用 VeryLazy 延迟加载，避免 wakatime-cli 的安装检查拖慢启动。
    { 'wakatime/vim-wakatime', event = 'VeryLazy' },
}
