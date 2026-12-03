# Neovim 使用指南

本文对应仓库中的 `.config/nvim`，说明结构、检索方式（VSCode 风格快捷键与 fzf 式模糊检索）、键位、LSP、格式化、Git 和常用插件。

## 目录结构

```
.config/nvim/
├── init.lua                  # 入口：basic → lazy.nvim → settings/commands
├── lua/
│   ├── basic.lua             # 基础选项（行号、搜索、缩进、超时等）
│   ├── settings.lua          # 窗口/标签/保存/Vim 兼容键位
│   ├── commands.lua          # 自定义命令（:Format/:OR/:Gcmake ...）
│   ├── custom_keys.lua       # 集中定义键位
│   ├── custom_opts.lua       # 外观选项
│   ├── languages/            # go.lua、rust.lua
│   └── plugins/              # 各功能插件模块（lazy.nvim spec）
│       ├── find.lua          # Telescope 检索（本次增强重点）
│       ├── git.lua           # gitsigns / diffview / fugitive
│       ├── lsp.lua           # mason + lspconfig
│       ├── lspconfig/config.lua
│       ├── comments.lua  formatting.lua  snippets.lua  ...
│       └── whichkey.lua      # 按键提示
└── misc/recommended/         # 可选推荐配置（未自动加载）
```

插件由 lazy.nvim 管理：`:Lazy` 查看/安装/更新，`:Lazy sync` 同步。语言服务器与格式化器由 mason 管理：`:Mason`。

> 首次安装、弱网/镜像、Windows 配置目录等安装问题见 [README 的「安装」章节](README.md#安装)。

## 检索（VSCode 风格 + fzf 式模糊检索）

检索由 **Telescope** 提供（无需安装外部 `fzf` 二进制，全文检索依赖 `rg`）。

| 键位 | 作用 |
| --- | --- |
| `Ctrl-p` | **快速打开文件**（VSCode 风格 Quick Open） |
| `,f` | 查找文件（与 `Ctrl-p` 相同） |
| `,g` | 全文检索（live grep，边输入边过滤） |
| `,w` | 检索光标下单词 |
| `,b` | 缓冲区列表 |
| `,S` | 当前文件符号（需 LSP） |
| `,W` | 工作区符号（需 LSP） |
| `,?` | **快捷键面板**：列出全部按键映射，可模糊搜索并回车执行 |
| `,;` | **命令面板**：列出全部 Ex 命令，可模糊搜索并回车执行 |

说明：`,f` / `,g` 是**完整按键**，后面不再有更长的子映射，因此按下即打开，不会等待超时。原先的 `,ff` / `,fg` / `,fc` / `,fb` / `,fs` / `,fS` 已被上述键位取代。

### 查看可用按键（两种方式）

1. **which-key**：按下任意前缀键（`,f`、`,g`、`g`、`<Space>` 等）后停 1 秒，底部整行面板会列出该前缀下可用的后续按键及说明（见下一节）。
2. **Telescope 快捷键面板**：按 `,?` 打开，列出全部模式下的按键映射（`按键 | 描述`），输入内容可模糊过滤（例如输入 `,g` 只看 `,g` 前缀的按键），回车直接执行该按键。

两者互补：日常用 which-key 快速扫一眼，记不清具体按键时用 `,?` 搜索。

### Telescope 窗口内

| 键位 | 作用 |
| --- | --- |
| `Ctrl-n` / `Ctrl-p` | 下一个 / 上一个候选 |
| `Enter` | 打开选中项 |
| `Ctrl-c` | 关闭检索窗口 |
| `Ctrl-Up` / `Ctrl-Down` | 调高 / 调低窗口 |
| `Ctrl-Right` / `Ctrl-Left` | 调宽 / 调窄窗口 |

窗口默认占屏幕宽度的 90%、高度的 85%；方向键每次调整 5%，宽度最小 40%、高度最小 30%。

## 按键提示（which-key）

按下前缀键（如 `,`、`g`、`<Space>`）后停 **1 秒**，底部整行面板会列出可用的后续按键及说明。提示延迟与 `timeoutlen`（1000ms）一致。

- 想立刻看到可搜索的完整列表：按 `,?` 打开 Telescope 快捷键面板。
- 想按前缀查看：按 `,?` 后在搜索框输入 `,g`、`gb` 等前缀即可过滤。

## 通用键位

| 操作 | 键位 |
| --- | --- |
| 插入模式回普通模式 | `jj` |
| 快速上下移动 | `E` / `W`（5 行） |
| 行首 / 行尾 | `Ctrl-h` / `Ctrl-l` |
| 窗口间移动 | `Space+h/j/k/l` |
| 调整分屏高度 / 宽度 | `,j` `,k` / `,h` `,l` |
| 新建上/下/左/右分屏 | `,u` / `,o` / `,p` / `,i` |
| 标签页 | `tu` `tU` `tn` `tp` `tmn` `tmp` `tc` |
| 保存 | `Ctrl-s` |
| 文件树 / Git 状态 / 大纲 | `,n`（或 `F9`）/ `F8` / `F7` |
| 浮动终端 | `Alt+j` |
| 切换会话 | `,ss` |
| 缓冲区编号跳转 | `,B` |
| 跳转到任意位置 | `,,`（flash.nvim） |
| 对齐文本 | `ga` / `gA` |
| 翻译光标下单词 | `,y`（需外部 `ici`） |

## 注释（Comment.nvim）

| 键位 | 作用 |
| --- | --- |
| `,c{motion}` | 反转注释（如 `,cj`、`,c3j`、`,cip`、`,cG`） |
| `'c{motion}` | 添加注释（同上动作） |
| `,cd` | 复制当前行，原行注释 |
| `gcc` / `gbc` | 行注释 / 块注释（插件自带） |

## Vim-GitGutter 对应键位

为避免与 `,g`（全文检索）冲突，hunk 操作改用非 Leader 键：

| 键位 | 作用 |
| --- | --- |
| `]h` / `[h` | 下一个 / 上一个 hunk |
| `gh` | 预览当前 hunk |
| `Space+g` | 打开 Git 状态缓冲区（vim-fugitive） |
| `,df` / `,dc` | 打开 / 关闭 Diffview |

## LSP

| 键位 | 作用 |
| --- | --- |
| `gd` / `gD` / `gi` / `gr` | 定义 / 声明 / 实现 / 引用 |
| `K` | 悬浮文档 |
| `,rn` | 重命名 |
| `,cf` | 格式化当前缓冲区（LSP） |
| `,f`（可视模式） | 格式化选中内容 |
| `,d` / `,-` / `,=` | 诊断列表 / 上一个 / 下一个 |
| `,qf` | 修复当前诊断 |
| `Space+e` / `Space+q` / `Space+ca` / `Space+D` | 诊断浮窗 / 位置列表 / 代码操作 / 类型定义 |

语言服务器由 mason 安装：`clangd`、`pyright`、`jsonls`、`bashls`、`cmake`、`rust_analyzer`、`vimls`（`gopls` 需 Go 工具链，未自动安装）。具体服务器设置在 `lua/plugins/lspconfig/config.lua`。

## 补全与片段

- nvim-cmp：`Tab`/`Shift-Tab` 选择、`Enter` 确认、`Ctrl-Space` 触发、`Ctrl-e` 取消、`Ctrl-b`/`Ctrl-f` 滚动文档。
- LuaSnip：`Ctrl-Tab` 展开，`Tab`/`Shift-Tab` 在片段占位符间跳转；片段集来自 friendly-snippets。

## 格式化（conform.nvim）

- `:Format` 格式化当前缓冲区；`:Prettier` 强制使用 prettier。
- 保存时自动格式化 `json`/`css`/`markdown`。
- 各语言默认格式化器：stylua（Lua）、prettier（JSON/CSS/HTML/Markdown/YAML）、clang-format（C/C++）、cmake_format、rustfmt、gofmt。
- 格式化器由 mason-conform 安装。

## Git

- gitsigns 在行号列显示增/改/删标记，`:Gitsigns` 子命令可暂存 hunk、查看 blame 等。
- `Space+g` 打开 fugitive 状态缓冲区；`:Git` 系列命令可用。
- `,df` / `,dc` 打开/关闭 Diffview。
- neo-tree 的 Git 状态视图：`F8` 或 `,n` 后切换 source。

## 其它插件速查

| 功能 | 插件 / 键位 |
| --- | --- |
| 文件树 | neo-tree：`,n` / `F9` |
| 大纲 | aerial：`F7` |
| 标签栏 | bufferline：`,B` 按编号跳转 |
| 状态栏 | lualine（主题 hardhacker） |
| 启动页 | dashboard-nvim |
| 终端 | toggleterm：`Alt+j` |
| 会话 | neovim-session-manager：`,ss` |
| 主题 | hardhacker / `:colorscheme hardhacker` |
| 通知 | nvim-notify |
| 高亮 | Tree-sitter（Neovim 自带 lua/vim/c/markdown 等解析器）、nvim-colorizer、vim-illuminate |
| 标记 | marks.nvim |
| 缓冲区删除 | `:Bdelete`（bufdelete） |

## 自定义命令

| 命令 | 作用 |
| --- | --- |
| `:Format` | 格式化当前缓冲区 |
| `:Prettier` | 用 prettier 格式化 |
| `:OR` | 整理 import（LSP） |
| `:Fold` | 切换光标所在折叠 |
| `:Gcmake` | 为 CMake 项目生成 `compile_commands.json` 到 `.vscode` |

## 排错

- `:checkhealth`：检查插件、LSP、treesitter 等健康状态。
- `:Lazy`：查看插件安装/更新状态；`X` 清理、`P` 查看性能。
- `:Mason`：查看语言服务器/格式化器安装进度。
- 插件下载失败、镜像与 tarball 兜底方案见 [README「安装」](README.md#安装)。
- Tree-sitter 解析器：默认可用的语言由 Neovim 自带；安装其他语言需 C 编译器后执行 `:TSInstall <lang>`。
