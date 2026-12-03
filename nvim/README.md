# Neovim 0.12+

使用内置 `vim.pack` 管理 Snacks（Dashboard 和 Picker）、Flash、Oil、Catppuccin 和 Which-key。主题为 Catppuccin Mocha，编辑区和浮窗背景透明。首次启动会按 `nvim-pack-lock.json` 安装插件。按 `<leader>l` 查看插件更新，在更新页面执行 `:write` 确认。

插入模式启用原生 `autocomplete`。候选来自缓冲区和已连接的 LSP。按 Tab 接受候选，Enter 正常换行，Ctrl-X Ctrl-F 补全磁盘路径。

## 常用快捷键

Leader 是空格，按下后稍等即可看到 Which-key 的快捷键提示。

| 快捷键 | 功能 |
| --- | --- |
| `<leader>e` | 在普通窗口打开 Oil |
| `<leader>n` | 开关当前窗口的行号 |
| `-` | 在浮窗打开 Oil |
| `<leader><space>` / `<leader>ff` | 在当前工作目录搜索文件 |
| `<leader>/` / `<leader>sg` | 搜索文本（需要 `rg`） |
| `<leader>,` / `<leader>fr` | 搜索缓冲区 / 最近文件 |
| `<S-h>` / `<S-l>` | 上一个 / 下一个缓冲区 |
| `<leader>bd` | 关闭缓冲区 |
| `s` / `S` | Flash 跳转 / Treesitter 选择（需要对应 parser） |
| `<leader>xx` / `<leader>xX` | 项目 / 当前文件诊断 |
| `<leader>cs` / `<leader>sS` | 当前文件 / 工作区符号 |
| `gd` / `gr` / `gI` / `gy` | 定义 / 引用 / 实现 / 类型定义 |
| `K` / `<leader>cr` / `<leader>ca` | 悬浮文档 / 重命名 / 代码操作 |
| `<leader>cf` | 手动使用 LSP 格式化（支持选区） |

## 语言服务

`lua/config/lsp.lua` 使用原生 LSP 配置 Lua、Python、TypeScript/JavaScript、Vue 和 Markdown。只启用已安装的语言服务器，可复用 `stdpath("data")/mason/bin` 中的程序。Vue 的 TypeScript 插件仍从原有 Mason 安装目录读取。

启动 Neovim 前激活 Python 环境。Pyright 按 Conda、虚拟环境、PATH 中的 `python` 和 `python3` 的顺序查找解释器。切换环境后重启 Neovim。
