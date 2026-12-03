# Vim 使用指南

本文对应仓库中的 `.vimrc` 与 `.vim/coc-settings.json`，说明基础设置、键位、插件（vim-plug 管理）和 Coc.nvim 用法。

## 基础设置

| 设置 | 值 | 说明 |
| --- | --- | --- |
| 行号 | `number` + `relativenumber` | 当前行绝对行号，其余行相对行号 |
| 缩进 | tabstop=4 / shiftwidth=4 / softtabstop=4 / expandtab | 4 空格缩进 |
| Leader | `,` | 所有自定义快捷键前缀 |
| 搜索 | `hlsearch` + `incsearch` + `ignorecase` + `smartcase` + `gdefault` | 增量搜索；替换默认全局替换 |
| 鼠标 | `mouse=a` | 全模式鼠标 |
| 状态栏 | `laststatus=2` + vim-airline | 插入/普通模式状态栏颜色切换 |
| 其它 | `hidden`、`nobackup`、`nowritebackup`、`signcolumn=yes`、`nowrap`、`encoding=utf-8` | |

## 键位

### 编辑与移动

| 键位 | 作用 |
| --- | --- |
| `jj`（插入模式） | 回到普通模式 |
| `Ctrl-[` | 回到普通模式（普通/可视/替换/命令模式均绑定） |
| `E` / `W` | 向下 / 向上移动 5 行 |
| `Ctrl-h` / `Ctrl-l` | 行首 / 行尾 |
| `,y` | 用外部 `ici` 命令翻译光标下单词 |
| `Ctrl-a` / `Ctrl-x` / `Q` | 被禁用，避免误触 |

### 窗口与分屏

| 键位 | 作用 |
| --- | --- |
| `Space+h/j/k/l` | 在分屏间左/下/上/右移动 |
| `,j` / `,k` | 调整水平分屏高度 |
| `,h` / `,l` | 调整垂直分屏宽度 |
| `,u` / `,o` | 在上方 / 下方新建水平分屏 |
| `,p` / `,i` | 在左侧 / 右侧新建垂直分屏 |

### 标签页

| 键位 | 作用 |
| --- | --- |
| `tu` | 新建标签页 |
| `tU` | 当前缓冲区复制到新标签页 |
| `tn` / `tp` | 下一个 / 上一个标签页 |
| `tmn` / `tmp` | 向后 / 向前移动标签页 |
| `tc` | 关闭标签页 |

### NERDTree

- `,n`：打开/关闭文件树（配置为启动时自动打开，只剩它一个窗口时自动关闭）。
- 显示隐藏文件（`NERDTreeShowHidden=1`），目录箭头为 `▸` / `▾`。
- 插件：NERDTree + nerdtree-git-plugin（Git 状态标记）+ vim-nerdtree-syntax-highlight（图标着色）。

## 插件管理（vim-plug）

`.vimrc` 启动时若发现没有 vim-plug 会自动 `curl` 安装，然后声明插件列表。常用命令：

| 命令 | 作用 |
| --- | --- |
| `:PlugInstall` | 安装缺失插件 |
| `:PlugUpdate` | 更新插件 |
| `:PlugClean` | 删除已移除的插件 |
| `:PlugStatus` | 查看插件状态 |

插件目录：Linux 为 `~/.vim/plugged`，Windows 为 `~/vimfiles/plugged`。

主要插件：NERDTree、nerdcommenter、ultisnips + vim-snippets、coc.nvim、vim-airline、vim-devicons、vim-gitgutter、vim-fugitive、vim-easymotion、vim-easy-align、vim-signature、auto-pairs、fzf、vim-go、wakatime 等。

## Coc.nvim（LSP / 补全）

扩展在 `g:coc_global_extensions` 中声明：`coc-clangd`、`coc-vimlsp`、`coc-sh`、`coc-cmake`、`coc-pyright`、`coc-json`、`coc-prettier`、`coc-marketplace`、`coc-highlight`、`coc-rust-analyzer`。

### 补全

| 键位 | 作用 |
| --- | --- |
| `Tab` / `Shift-Tab` | 下一个 / 上一个候选 |
| `Enter` | 确认候选 |
| `Ctrl-o`（Neovim）/ `Ctrl-@`（Vim） | 手动触发补全 |
| `Ctrl-f` / `Ctrl-b` | 滚动悬浮文档 |

### 跳转与重构

| 键位 | 作用 |
| --- | --- |
| `gd` / `gy` / `gi` / `gr` | 定义 / 类型定义 / 实现 / 引用 |
| `K` | 悬浮文档 |
| `,rn` | 重命名符号 |
| `,f`（普通/可视模式） | 格式化当前文件 / 选中内容 |
| `,qf` | 修复当前诊断 |

### 诊断

| 键位 | 作用 |
| --- | --- |
| `,d` | 诊断列表 |
| `,-` / `,=` | 上一个 / 下一个诊断 |

### CocList 与命令

| 键位 | 作用 |
| --- | --- |
| `Space+g` | Git 状态列表 |
| `Space+d` | 诊断列表 |
| `Space+e` | 扩展管理（coc-marketplace） |
| `Space+c` | 命令列表 |
| `Space+o` | 当前文件大纲 |
| `Space+s` | 工作区符号 |
| `Space+n` / `Space+p` | 列表下一项 / 上一项 |
| `Space+r` | 恢复上次列表 |

自定义命令：`:Format`（格式化）、`:Prettier`（强制 prettier）、`:Fold`（折叠）、`:OR`（整理 import）、`:Gcmake`（为 CMake 项目生成 `compile_commands.json` 到 `.vscode`）。

`.vim/coc-settings.json` 中关闭了内联提示（`inlayHint.display=false`），限定 `json`/`css`/`markdown` 保存时自动格式化，并配置 CMake 与 Bash 语言服务器。

## 其它插件速查

| 插件 | 用法 |
| --- | --- |
| nerdcommenter | `,c<动作>` 反转注释、`'c<动作>` 添加注释、`,cd` 复制当前行并注释原行；注释符后自动加空格 |
| ultisnips + vim-snippets | `Ctrl-Tab` 展开、`Ctrl-b` 下一个占位符、`Ctrl-z` 上一个 |
| vim-easymotion | 默认 `<leader><leader>` 前缀 + 动作（如 `, , w`） |
| vim-easy-align | `ga` 进入对齐模式，配合分隔符 |
| vim-signature | 标记（mark）的显示、跳转与管理 |
| vim-gitgutter | `,gf` 折叠未改动行、`,gd` 预览 hunk、`,g-` / `,g=` 上一个/下一个 hunk |
| vim-fugitive | `:Git` 打开状态窗口，`-` 暂存/取消暂存，`cc` 提交；`:Gdiffsplit` 查看差异 |
| vim-airline | 状态栏；主题 `qwq`，右侧显示百分比 |
| vim-wakatime | 编码时间统计（需 wakatime-cli） |

## 常见问题

- **补全不出现**：确认 `node` 可用（coc 依赖 Node.js），执行 `:CocInfo` 检查扩展状态。
- **插件安装失败**：`:PlugStatus` 查看错误；Windows 需要 `curl`/`git` 可用。
- **状态栏颜色异常**：由 `InsertStatuslineColor` 函数按模式改色，属正常行为。
