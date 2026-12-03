return {
    -- Syntax highlighting
    -- nvim-treesitter 的 main 分支需要在本地编译解析器（依赖 C 编译器），
    -- 而 master 分支在 Windows 上对预编译解析器更友好，所以锁定 master。
    --
    -- 本机没有 cc/gcc/clang/cl，GitHub 也不可达，因此不自动安装/编译解析器：
    --   * 不设置 build = ':TSUpdate'（会在启动时同步下载而卡住）
    --   * ensure_installed 留空、auto_install 关闭（否则每次启动都尝试编译并报
    --     "No C compiler found"）
    -- Neovim 自带 c/lua/vim/vimdoc/query/markdown 解析器，日常编辑配置足够；
    -- 需要其它语言时，安装 C 编译器后执行 :TSInstall <语言>。
    {
        'nvim-treesitter/nvim-treesitter',
        branch = 'master',
        config = function()
            require'nvim-treesitter.configs'.setup {
                ensure_installed = { },
                sync_install = false,
                auto_install = false,
                ignore_install = { },

                highlight = {
                    enable = true,
                    disable = { },
                    disable = function(lang, buf)
                        local max_filesize = 100 * 1024 -- 100 KB
                        local ok, stats = pcall(vim.loop.fs_stat, vim.api.nvim_buf_get_name(buf))
                        if ok and stats and stats.size > max_filesize then
                            return true
                        end
                    end,
                    additional_vim_regex_highlighting = false,
                },
            }
        end
    },

    -- Colors highlighting
    {
        'NvChad/nvim-colorizer.lua',
        config = function(plun)
            require 'colorizer'.setup{
                user_default_options = {
                    names = false,
                },
            }
        end,
    },
}
