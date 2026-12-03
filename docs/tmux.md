# tmux 使用指南

本文对应仓库中的 `.tmux.conf`。默认前缀键是 **`Ctrl-b`**（配置里保留了 `P` 键在 `Ctrl-b` / `Ctrl-a` 之间切换前缀，见下文）。

## 基本约定

- 状态栏在**顶部**（`status-position top`）。
- 终端类型 `tmux-256color`，开启 256 色与 truecolor。
- 窗口号、面板号都从 **1** 开始，关闭窗口后自动重排序号（`renumber-windows`）。
- 鼠标已开启（`set -g mouse on`），可直接点击切面板、拖动调整、滚轮翻历史。
- 历史行数 `65536`，开启活动监视（`monitor-activity`）。
- `escape-time 0`，减少与 Vim 的 Esc 延迟冲突。

## 面板（pane）

| 按键（前缀后，或直接） | 作用 |
| --- | --- |
| `Ctrl-h` / `Ctrl-j` / `Ctrl-k` / `Ctrl-l` | 切换面板；若当前面板在跑 Vim/Neovim 则把按键透传给编辑器 |
| `h` / `j` / `k` / `l`（前缀后） | 无条件切换面板（左/下/上/右） |
| `H` / `J` / `K` / `L` | 按住可连续调整面板大小（每次 5 格） |
| `Ctrl-Left` / `Ctrl-Right` / `Ctrl-Up` / `Ctrl-Down` | 调整面板大小（直接按键，无需前缀） |
| `\|`（前缀后） | 左右分屏 |
| `-`（前缀后） | 上下分屏 |
| `X`（前缀后） | 关闭当前面板（`x` 已被解绑，避免误触） |
| `<` / `>`（前缀后） | 禁用 / 启用当前面板的键盘输入，并显示提示 |
| `@`（前缀后） | 把已有面板/窗口合并进当前窗口 |

## 窗口（window）

| 按键 | 作用 |
| --- | --- |
| `c`（前缀后） | 新窗口，**继承当前路径** |
| `N`（前缀后） | 恢复自动重命名窗口 |
| `C-k`（前缀后） | 清空滚动历史并提示 |
| `P`（前缀后） | 切换前缀键：`Ctrl-b` ⇄ `Ctrl-a`（"passthrough"） |

## 复制模式

- 前缀 + `m`：进入 copy-mode（也支持鼠标滚轮）。
- 前缀 + `v`：粘贴缓冲区内容。
- copy-mode-vi 下：`v` 开始选择，`V` 矩形选择（块选择）。
- copy-mode-vi 下：`y` 复制并退出，内容通过 `xclip` 进入系统剪贴板（需要 X11 的 `xclip`；WSL/macOS 请换成 `clip.exe` / `pbcopy`）。

## 重载配置

两个键都可用，改完 `.tmux.conf` 立即生效：

- 前缀 + `r`
- 前缀 + `Ctrl-r`

都会执行 `source-file ~/.tmux.conf` 并提示 `tmux.conf reloaded`。

## 本地个性化

若存在 `~/.tmux_local.conf`，会在配置末尾自动加载，可放机器相关的私有设置而不污染仓库。

## 外观

- 状态栏：Solarized 256 配色（`colour235` / `colour136`），左侧显示 `会话:窗口.面板`，禁用输入的面板会变红；右侧显示日期、时间、主机名（可用 `~/.name` 覆盖主机名）。
- 面板编号显示 2 秒（`display-panes-time 2000`），活动面板橙色、普通面板蓝色。
- 时钟模式颜色为绿色。
- 支持 undercurl（波浪下划线）与下划线颜色。

## 常用命令速查

```bash
tmux                     # 新建会话
tmux new -s work         # 命名会话
tmux ls                  # 列出会话
tmux attach -t work      # 附着会话
tmux kill-session -t work
prefix + d               # 分离会话
prefix + s               # 会话列表
prefix + w               # 窗口列表
prefix + ,               # 重命名窗口
prefix + ?               # 查看全部按键绑定
```

## 与编辑器的协作

配置中的 `is_vim` 检测用于让 `Ctrl-h/j/k/l` 在编辑器内仍是编辑动作、在普通 shell 面板里才切换面板。使用 Neovim 时若想在编辑器内也用 `Ctrl-h/j/k/l` 切分屏，可配合 `smart-splits.nvim`（仓库 Neovim 配置中的 `<Space>h/j/k/l` 已提供窗口切换）。
