-- rust-analyzer 由 mason-lspconfig 负责安装与启用（见 lua/plugins/lsp.lua），
-- 具体语言服务器设置写在 lua/plugins/lspconfig/config.lua。
--
-- 原先的 simrat39/rust-tools.nvim 已归档停止维护，且 .vimrc 时代为它写的
-- hover/code-action 映射全部处于注释状态，因此这里不再需要额外插件。
return {}
