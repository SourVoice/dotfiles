# Dotfiles 使用说明

本文按仓库中的配置文件逐项说明用途，并汇总 Vim/Neovim 的常用键位。

## 使用指南

各工具的详细使用说明：

| 指南 | 内容 |
| --- | --- |
| [Bash 使用指南](bash.md) | 加载顺序、vi 模式、补全、别名、提示符、工具链、WakaTime、WSL 代理 |
| [Vim 使用指南](vim.md) | 基础设置、键位、vim-plug、Coc.nvim、各插件用法 |
| [Neovim 使用指南](neovim.md) | 目录结构、检索（`Ctrl-p`/`,f`/`,g`）、LSP、格式化、Git、插件 |
| [tmux 使用指南](tmux.md) | 前缀键、面板/窗口、复制模式、重载配置、外观 |

## 安装

Linux 在仓库根目录运行 `bash install.sh`；Windows 在 PowerShell 中运行 `Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass`，然后执行 `./install.ps1`。脚本会把支持的配置链接到用户目录，已有目标会移入 `dotfiles_old`。Neovim 配置会链接到 `.config/nvim`；Vim、VS Code 和 shell 配置也由脚本处理。目录始终使用 junction；单文件优先使用符号链接，当前进程无权创建时自动退化为硬链接（同卷、免权限），启用开发者模式后重跑安装即可升级为符号链接。Windows 上的 Neovim 实际从 `%LOCALAPPDATA%\nvim` 读取配置，脚本会额外把该目录链接到 checkout，否则 `.config/nvim` 不会被加载。

Neovim 首次启动时会由 lazy.nvim 下载插件，并由 mason 安装 clangd、pyright、jsonls、bashls、cmake-language-server、rust-analyzer、vimls 等语言服务器，以及 prettier、stylua、clang-format、cmake-format 等格式化器（需要 Node/Python 工具链；gopls 需要 Go 工具链，未列入自动安装）。全文检索需要在 `PATH` 中安装 `ripgrep`（提供 `rg`）；符号搜索需要对应的 LSP 服务器已安装并连接到当前项目。`.claude/settings.json` 和 `.bash_prompt` 当前不在安装脚本的链接列表中。

首次安装插件时请**只开一个 Neovim 窗口**并等它装完（`:Lazy` 面板可查看进度）。lazy 在 Windows 上默认按「CPU 核数 × 2」并发克隆，弱网下多个实例或高并发会互相覆盖 `.git` 目录，出现 `index-pack failed`、`.git/config: No such file or directory` 一类错误；本仓库的 `init.lua` 已改为串行 + 限速，并关闭了 `--filter=blob:none` 部分克隆。

如果 GitHub 主站不可达而镜像可用，可以在启动安装的终端里临时让 git 走镜像（不会改动全局 git 配置）：

```powershell
$env:GIT_CONFIG_COUNT='2'
$env:GIT_CONFIG_KEY_0='url.https://ghproxy.net/https://github.com/.insteadOf'
$env:GIT_CONFIG_VALUE_0='https://github.com/'
$env:GIT_CONFIG_KEY_1='http.version'
$env:GIT_CONFIG_VALUE_1='HTTP/1.1'
nvim +"Lazy! install" +qa
```

`http.version=HTTP/1.1` 用于规避弱网/代理下常见的 `curl 92 ... HTTP/2 stream was not closed cleanly` 克隆失败。如果连镜像的 git 协议都不稳定，可以退回 tarball 方式：从 `https://codeload.github.com/<owner>/<repo>/tar.gz/refs/heads/<branch>` 下载后解压到 `%LOCALAPPDATA%\nvim-data\lazy\<插件目录名>`，再在该目录执行 `git init`、`git remote add origin <仓库地址>`、`git add -A`、`git commit`，lazy 即会认为该插件已安装（目录名必须与配置里的插件名一致，例如主题插件的目录名是 `hardhacker`）。

## Vim 与 Neovim 键位

两种编辑器的 Leader 键均为逗号 `,`。Neovim 在 Vim 原有基础上继续保留 LSP、Telescope 和插件快捷键。

| 操作 | 键位 | 说明 |
| --- | --- | --- |
| 插入模式回普通模式 | `jj` | 插入模式输入两个 `j` |
| 快速上下移动 | `E` / `W` | 向下/向上移动 5 行 |
| 跳到行首/行尾 | `Ctrl+h` / `Ctrl+l` | 普通模式下移动光标 |
| 窗口间移动 | `Space+h/j/k/l` | 左/下/上/右切换分屏 |
| 分屏高度调整 | `,j` / `,k` | 增高/降低当前分屏 |
| 分屏宽度调整 | `,h` / `,l` | 加宽/缩窄当前分屏 |
| 新建上/下方水平分屏 | `,u` / `,o` | 在当前窗口上方/下方打开分屏 |
| 新建左/右侧垂直分屏 | `,p` / `,i` | 在当前窗口左侧/右侧打开分屏 |
| 新建标签页 | `tu` | 新建空标签页 |
| 当前缓冲区复制到标签页 | `tU` | 新建标签页并载入当前文件 |
| 下一个/上一个标签页 | `tn` / `tp` | 切换标签页 |
| 向后/向前移动标签页 | `tmn` / `tmp` | 调整当前标签页顺序 |
| 关闭标签页 | `tc` | 关闭当前标签页 |

Neovim 另外提供：

| 操作 | 键位 |
| --- | --- |
| 快速打开文件（VSCode 风格） | `Ctrl-p` / `,f` |
| 全文搜索 | `,g` |
| 搜索光标下单词 | `,w` |
| 搜索缓冲区 | `,b` |
| 当前文件符号 | `,S` |
| 工作区符号 | `,W` |
| 缓冲区编号跳转 | `,B` |
| 快捷键面板（列出全部按键） | `,?` |
| 命令面板（列出全部命令） | `,;` |
| Telescope 窗口增高/降低 | `Ctrl+Up` / `Ctrl+Down` |
| Telescope 窗口加宽/缩窄 | `Ctrl+Right` / `Ctrl+Left` |
| LSP 跳转定义/引用/声明/实现 | `gd` / `gr` / `gD` / `gi` |
| LSP 重命名/格式化 | `,rn` / `,cf` |
| 文件树/ Git 状态/大纲 | `,n` 或 `F9` / `F8` / `F7` |
| 浮动终端 | `Alt+j` |
| 切换会话 | `,ss` |

Telescope 窗口默认约占屏幕宽度的 90%、高度的 85%。方向键每次调整 5%；宽度最小 40%、高度最小 30%，最大为屏幕的 100%。这些快捷键在 Telescope 插入模式和普通模式均可用。Neovim 的 `,h` 会加宽、`,l` 会缩窄，与 Vim 的分屏尺寸方向一致。

Neovim 还补齐了 Vim 侧已有功能对应的快捷键：

| 操作 | 键位 | 说明 |
| --- | --- | --- |
| 反转/添加注释 | `,c{motion}` / `'c{motion}` | 支持 `j k gg G ( ) { } as is ap ip` 等动作，以及 `,c5j`、`'c3k` 这类行数前缀 |
| 复制当前行并注释原行 | `,cd` | 对应 Vim 的 `,cyp` |
| 诊断列表 / 上一个 / 下一个 | `,d` / `,-` / `,=` | 对应 coc diagnostics 映射 |
| 修复当前诊断 | `,qf` | 应用 quickfix 类代码操作 |
| 格式化当前缓冲区 / 选中内容 | `,cf` / `,f`（可视模式） | conform.nvim 驱动 |
| 跳转到任意位置 | `,,` | flash.nvim，对应 easymotion 的 `,` 前缀 |
| 对齐文本 | `ga` / `gA` | mini.align，对应 vim-easy-align |
| 上一个/下一个/预览 Git hunk | `]h` / `[h` / `gh` | gitsigns；改用非 Leader 键，避免与 `,g`（全文检索）冲突 |
| Git 状态缓冲区 | `Space+g` | vim-fugitive，对应 coc gstatus |
| LSP 诊断悬浮 / 位置列表 | `Space+e` / `Space+q` | 与原有映射保持一致 |

标签页、分屏等前缀式快捷键依赖映射超时，因此 `timeout` 已开启（1000ms，与 which-key 的提示延迟一致）。按下 `,`、`<Space>` 这类前缀后停 1 秒，which-key 会在**底部面板**列出后续可用按键及其说明。

## Vim 与 Neovim 的插件对应关系

Neovim 一侧按 Vim 现有功能逐项迁移到仍在维护的对应插件：

| Vim 插件 | 功能 | Neovim 对应 |
| --- | --- | --- |
| vim-plug | 插件管理 | lazy.nvim |
| NERDTree + nerdtree-git-plugin | 文件树与 Git 标记 | neo-tree.nvim |
| nerdtree-syntax-highlight | 文件树高亮 | neo-tree.nvim 内建 |
| vim-devicons | 文件图标 | nvim-web-devicons |
| nerdcommenter | 注释、动作组合、计数 | Comment.nvim |
| coc.nvim（含 clangd/pyright/json/sh/cmake/rust 扩展） | LSP 与补全 | mason.nvim + mason-lspconfig + nvim-lspconfig；补全用 nvim-cmp |
| coc-highlight | 光标下符号高亮 | vim-illuminate |
| coc-prettier / null-ls | 格式化 | conform.nvim + mason-conform |
| ultisnips + vim-snippets | 代码片段 | LuaSnip + friendly-snippets + cmp_luasnip |
| vim-easy-align | 文本对齐 | mini.align |
| vim-easymotion | 标签跳转 | flash.nvim |
| vim-signature | 标记显示与管理 | marks.nvim |
| vim-gitgutter | Git 差异标记 | gitsigns.nvim |
| vim-fugitive | Git 状态、提交、diff | vim-fugitive（同一插件，Vim/Neovim 通用） |
| vim-airline + themes | 状态栏 | lualine.nvim |
| fzf | 模糊查找 | telescope.nvim |
| vim-wakatime | 编码时间统计 | vim-wakatime（同一插件） |
| vim-go | Go 开发命令 | go.nvim（gopls 由 mason 安装，需 Go 工具链） |
| vim-lsp-cxx-highlight | C++ 符号语义高亮 | clangd 语义高亮（Neovim 内建 LSP 语义令牌） |
| L9、sparkup、vim-github-dashboard、gocode、vim-fireplace | 演示、过时或小众插件 | 未迁移；Clojure 可按需加 clojure-lsp |
| （Vim 侧无） | 前缀按键提示 | which-key.nvim（底部面板，延迟 1 秒） |

`,n` 用于切换 Vim 的 NERDTree 或 Neovim 的 Neo-tree；`,y` 调用外部 `ici` 命令翻译光标下单词，该命令需自行安装。Vim 启动时会自动打开 NERDTree；Neovim 用启动页代替该行为，需要时按 `,n` 或 `F9` 打开文件树。

## 文件说明

### 根目录与 Shell

- `.bashrc`：交互式 Bash 配置，包括 vi 编辑模式及 `[INSERT]`/`[NORMAL]` 状态提示、常用别名、补全、Node/Rust 环境和 WakaTime 初始化。首次执行时可能安装 WakaTime 相关组件。
- `.bash_profile`：登录 Bash 配置；设置 Tab 补全行为，并加载 `.bashrc`。
- `.bash_prompt`：可选的 Solarized 风格 Bash 提示符脚本，包含 Git 分支和工作区状态显示；当前未由安装脚本链接，也未由 `.bashrc` 加载。
- `.zshrc`：Zsh 配置，使用 Oh My Zsh 的 `robbyrussell` 主题，加载 vi 模式及若干插件，并设置 `la` 别名。
- `.gitconfig`：Git 用户名、邮箱和 `lg` 图形化提交历史别名。
- `.tmux.conf`：tmux 配置，包括 vi 复制模式、分屏/窗口导航与调整、鼠标支持、状态栏、滚动历史，以及 `Ctrl+r` 重载配置。
- `install.sh`：安装依赖并为 Vim、Neovim、VS Code 和 shell 配置创建符号链接；旧目标会备份到 `~/dotfiles_old`。
- `install.ps1`：Windows PowerShell 安装脚本，为同一组 Vim、Neovim、VS Code 和 shell 配置创建链接；已存在的目标按原相对路径备份到 `~/dotfiles_old`。

### Vim

- `.vimrc`：Vim 基础选项、逗号 Leader、编辑/窗口/标签页快捷键、vim-plug 插件列表、NERDTree、Coc、状态栏及 Git/语法高亮配置。
- `.vim/coc-settings.json`：Coc.nvim 补全显示、格式化文件类型和 CMake/Bash 语言服务器设置。

### Neovim

- `.config/nvim/init.lua`：Neovim 入口，初始化基础设置、lazy.nvim、插件/语言配置和最终快捷键设置。
- `.config/nvim/.gitignore`：忽略 Lua 编译产物、lazy.nvim 锁文件和本地私有插件配置。
- `.config/nvim/lua/commands.lua`：从 `.vimrc` 迁移的自定义命令（`:Gcmake`、`:Fold`、`:OR`、`:Format`、`:Prettier`）。
- `.config/nvim/lua/basic.lua`：编辑器选项，包括行号、搜索、缩进、折叠、备份和语法高亮。
- `.config/nvim/lua/settings.lua`：窗口、标签页、保存和 Vim 兼容键位的实际映射。
- `.config/nvim/lua/custom_keys.lua`：集中定义 Leader 键、插件快捷键、搜索、分屏尺寸和 LSP 快捷键。
- `.config/nvim/lua/custom_opts.lua`：文件树标题、标签栏样式、终端尺寸/透明度和启动页内容等外观选项。
- `.config/nvim/lua/languages/rust.lua`：Rust 配置入口；rust-analyzer 由 mason 安装，rust-tools 已归档不再使用。
- `.config/nvim/lua/languages/go.lua`：go.nvim，对应 Vim 的 vim-go。
- `.config/nvim/lua/plugins/autocmp/config.lua`：nvim-cmp 补全来源、确认/导航键和补全窗口样式。
- `.config/nvim/lua/plugins/coding.lua`：自动补全括号、标签配对和 nvim-cmp 插件声明。
- `.config/nvim/lua/plugins/colorschemes.lua`：主题插件声明。
- `.config/nvim/lua/plugins/dashboard-nvim/config.lua`：启动页的展示内容和快捷操作。
- `.config/nvim/lua/plugins/find.lua`：Telescope 检索（`Ctrl-p`/`,f` 快速打开文件、`,g` 全文检索、`,w` 光标词、`,b` 缓冲区、`,S`/`,W` 符号），并配置弹窗尺寸和调整键位。
- `.config/nvim/lua/plugins/git.lua`：gitsigns 标记与全局 hunk 映射、Diffview，以及 vim-fugitive。
- `.config/nvim/lua/plugins/highlight.lua`：Tree-sitter 语法高亮（使用 master 分支的预编译解析器）和颜色值高亮设置。
- `.config/nvim/lua/plugins/lsp.lua`：Mason 与 mason-lspconfig，按 coc extensions 列表安装并启用语言服务器。
- `.config/nvim/lua/plugins/lspconfig/config.lua`：LSP 诊断、跳转、重命名、格式化和代码操作映射，以及 cmake/clangd/pyright/rust-analyzer 的服务器设置。
- `.config/nvim/lua/plugins/lualine/config.lua`：状态栏主题及分支、差异、诊断、文件名等显示内容。
- `.config/nvim/lua/plugins/neo-tree/config.lua`：Neo-tree 文件系统、缓冲区和 Git 状态视图及其操作键。
- `.config/nvim/lua/plugins/nvim-web-devicons/config.lua`：文件类型图标和特定文件/扩展名图标覆盖。
- `.config/nvim/lua/plugins/smart-split/config.lua`：分屏尺寸调整动作；快捷键在 `custom_keys.lua` 定义。
- `.config/nvim/lua/plugins/align.lua`：mini.align，对应 vim-easy-align。
- `.config/nvim/lua/plugins/comments.lua`：Comment.nvim 及 `,c`/`'c` 动作映射，对应 nerdcommenter。
- `.config/nvim/lua/plugins/formatting.lua`：conform.nvim 与 mason-conform 的格式化配置和保存时格式化规则。
- `.config/nvim/lua/plugins/illuminate.lua`：光标下同词高亮，对应 coc-highlight。
- `.config/nvim/lua/plugins/marks.lua`：marks.nvim，对应 vim-signature。
- `.config/nvim/lua/plugins/misc.lua`：wakatime 等杂项插件（显式指定本地 wakatime-cli、关闭自动更新，避免 Python SSL 报错）。
- `.config/nvim/lua/plugins/motion.lua`：flash.nvim 标签跳转，对应 vim-easymotion。
- `.config/nvim/lua/plugins/snippets.lua`：LuaSnip、friendly-snippets 与 cmp_luasnip，对应 ultisnips/vim-snippets。
- `.config/nvim/lua/plugins/start_screen.lua`：启动页插件声明和加载时机。
- `.config/nvim/lua/plugins/terminal.lua`：浮动终端插件、尺寸和边框设置。
- `.config/nvim/lua/plugins/utils.lua`：通知、分屏调整、缓冲区删除和会话管理等工具插件。
- `.config/nvim/lua/plugins/view.lua`：状态栏、文件树、大纲、标签栏和输入界面插件声明。
- `.config/nvim/lua/plugins/whichkey.lua`：which-key 按键提示（底部面板，按下前缀 1 秒后弹出）。
- `.config/nvim/misc/recommended/markdown.lua`：Markdown 预览插件的可选配置示例；当前入口未自动加载此文件。

### VS Code 与 Claude

- `vscode/settings.json`：VS Code 文件关联、UTF-8 编码和 C/C++ IntelliSense 设置。
- `vscode/c_cpp_properties.json`：C/C++ include 路径、编译器、语言标准和 IntelliSense 模式。
- `vscode/.clang-format`：C++ 格式化风格，采用 LLVM 风格并设置 4 空格缩进、80 列宽等规则。
- `.claude/settings.json`：Claude Code 模型、界面状态栏、权限和交互偏好；当前安装脚本不会链接此文件。

### 文档

- `docs/README.md`：本文件，安装说明、键位汇总、Vim/Neovim 插件对应关系和文件说明。
- `docs/bash.md`：Bash 使用指南（加载顺序、vi 模式、补全、提示符、工具链、WSL 代理）。
- `docs/vim.md`：Vim 使用指南（设置、键位、vim-plug、Coc.nvim、插件）。
- `docs/neovim.md`：Neovim 使用指南（结构、检索、LSP、格式化、Git、插件、排错）。
- `docs/tmux.md`：tmux 使用指南（前缀键、面板/窗口、复制模式、重载、外观）。