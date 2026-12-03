# Bash 使用指南

本文对应仓库中的 `.bashrc`、`.bash_profile`（以及可选的 `.bash_prompt`、`.zshrc`），说明加载顺序、vi 模式、补全、提示符、工具链和可选扩展文件。

## 加载顺序

1. 登录 shell 读取 `~/.bash_profile`：设置 Tab 补全行为后，显式 `source ~/.bashrc`。
2. 交互式 shell 读取 `~/.bashrc`：vi 模式、历史、别名、提示符、工具链与扩展文件。
3. `.bashrc` 开头有保护：非交互 shell（`case $- in *i*) ...`）直接返回，不会污染脚本执行环境。
4. `.bash_prompt` 是独立的 Solarized 风格提示符脚本，当前**未被**安装脚本链接，也未被 `.bashrc` 加载；需要时自行 `source`。

## vi 编辑模式

`.bashrc` 中 `set -o vi` 把命令行变成 vi 键位，并在提示符中显示当前模式：

- 插入模式显示绿色 `[INSERT]`，普通模式显示红色 `[NORMAL]`。
- `Esc`：进入普通模式；`i` / `a` / `A` / `I` / `o` / `O`：回到插入模式。
- 普通模式常用命令：`h` `l` `w` `b` `e` `0` `^` `$`、`dd` 删除整行、`D` 删到行尾、`cc` 改整行、`yy` / `p` 复制粘贴、`u` 撤销、`x` 删字符、`r` 替换字符、`~` 切换大小写、`/` 向后搜索、`?` 向前搜索、`f` / `t` 行内跳转、`#` 注释当前命令。
- 普通模式下按 `v` 可在 `$EDITOR` 中编辑当前命令行。

## Tab 补全

| 设置 | 作用 |
| --- | --- |
| `bind 'TAB: menu-complete'` | Tab 循环选择候选，而不是仅补全公共前缀 |
| `set show-all-if-ambiguous on` | 有多项匹配时直接列出，不用按两次 Tab |
| `set menu-complete-display-prefix on` | 循环补全时保留公共前缀（bash 5+） |

## 历史记录

- `HISTCONTROL=ignoreboth`：忽略重复命令和以空格开头的命令。
- `shopt -s histappend`：退出时追加而不是覆盖历史文件。
- `HISTSIZE=1000` / `HISTFILESIZE=2000`。

## 别名与函数

- `ll` = `ls -alF`，`la` = `ls -A`，`l` = `ls -CF`，`duh` = `du -h --max-depth=0`。
- 若系统存在 `dircolors`，`ls` / `grep` / `fgrep` / `egrep` 自动带颜色。
- `alert`：长命令跑完后发送桌面通知（`sleep 10; alert`）。
- `~/.bash_aliases` 存在时自动加载。

## 提示符

`.bashrc` 用 `__bash_prompt` 生成 Codespaces 风格提示符：`用户名 ➜ 路径 (git 分支 ✗)`。

- 有未暂存改动时在分支后显示黄色 `✗`。
- `PROMPT_DIRTRIM=4` 限制深路径显示层级。
- 可通过 `codespaces-theme.hide-status=1` 隐藏 Git 状态。

## 可选扩展文件

`.bashrc` 会依次 source 以下文件（存在才加载）：

```
~/.bash_aliases  ~/.functions  ~/.path  ~/.dockerfunc
~/.extra         ~/.exports    ~/.git-prompt  ~/.bash-wakatime
```

可以把个人配置放到这些文件里，避免改动仓库中的 `.bashrc`。

## 工具链

| 工具 | 说明 |
| --- | --- |
| NVS | `$HOME/.nvs/nvs.sh`，Node 版本切换 |
| NVM | `$HOME/.nvm/nvm.sh` 与补全 |
| Rust | 检测到 `rustc` 时加载 `$HOME/.cargo/env` |
| fzf | 存在 `~/.fzf.bash` 时加载（提供 `Ctrl-r` / `Ctrl-t` / `Alt-c` 等） |
| WakaTime | 见下文 |

## WakaTime

首次启动时若没有 `~/.bash-wakatime`，会：

1. 用 `wakatime` 官方脚本安装 `wakatime-cli`；
2. 克隆 `gjsheep/bash-wakatime` 并复制为 `~/.bash-wakatime`。

之后每次交互式 shell 都会加载它统计编码时间。网络受限时可先手动准备 `~/.bash-wakatime` 以避免重复安装。

## WSL 代理（可选）

`.bashrc` 末尾检测到 WSL 时，会计算 WSL 与宿主机 IP，并定义 `test_proxy` 函数打印当前代理设置。代理导出语句默认被注释，需要时取消注释（Clash 用 `7890`，v2rayN 用 `10809`）：

```bash
export https_proxy=http://$host_ip:10809
export http_proxy=http://$host_ip:10809
```

## Zsh（补充）

`.zshrc` 使用 Oh My Zsh + `robbyrussell` 主题，启用 `colored-man-pages`、`colorize`、`z`、`autojump`、`zsh-wakatime`、`battery`、`zsh-vi-mode` 插件，并设置 `la` 别名。它和 Bash 配置互不影响。

## 常见问题

- **提示符不显示 `[NORMAL]`**：确认终端支持，且 `bind -v` 中 `show-mode-in-prompt` 为 `on`。
- **Tab 补全行为异常**：检查是否被发行版的 `/etc/bash.bashrc` 覆盖，本仓库配置在登录时由 `.bash_profile` 加载 `.bashrc`。
- **WakaTime 反复下载**：网络不可达时安装脚本会失败，可先放置好 `~/.bash-wakatime` 与 `wakatime-cli`。
