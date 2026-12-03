-- 按下前缀键（如 ,、g、<Space>）后延迟 1 秒，在底部面板列出可用的后续按键。
-- 适用于 which-key.nvim v3：布局由 preset 选择，classic 就是贴屏幕底部的整行面板。
-- 这里不设 event，随启动一起加载，确保 `:WhichKey` 命令与前缀提示在任何情况下都可用。
return {
    {
        'folke/which-key.nvim',
        opts = {
            preset = 'classic', -- 底部整行面板；想要居中的圆角面板可换成 'modern'
            delay = 1000, -- 按下前缀后 1 秒弹出
            win = {
                padding = { 1, 2 },
                title = true,
            },
            -- 给常用前缀分组命名，提示里显示为 "session +" 之类
            spec = {
                { '<leader>s', group = 'session' },
                { '<Space>', group = 'window' },
            },
        },
    },
}
