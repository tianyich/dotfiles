# Minimal Neovim + Snacks

独立配置，使用 lazy.nvim 管理 16 个插件，不依赖 LazyVim。需要 Neovim 0.11.3+。

- Snacks：文件浏览、搜索、通知、输入框、首页、终端、诊断与符号列表。
- Blink（固定在稳定的 v1 系列，避免 v2 开发版的破坏性变更）：LSP/路径/缓冲区/原生 snippet 补全，Tab 接受，Enter 换行。使用 Lua 模糊匹配，无需编译。
- 原生 LSP + nvim-lspconfig：Lua、Python（Pyright + Ruff）、TypeScript/JavaScript（vtsls）、Vue、Markdown。
- Conform：保存时格式化，缺少格式化程序时尝试 LSP。
- Flash 标签跳转（`s`）、Treesitter、Gitsigns、Which-key、Mini icons/pairs/surround、Catppuccin Frappe。
- Lualine 状态栏显示当前模式、分支、诊断、文件名和光标位置；Bufferline 显示已打开文件的标签；无 Noice、Trouble 或语言 extras。

## 配置入口

`lua/config/` 放选项、快捷键、自定义事件和插件管理器；`lua/plugins/` 中每个文件直接配置插件。
语言服务在 `lua/plugins/lspconfig.lua` 中使用 `vim.lsp.config` / `vim.lsp.enable` 配置，只启用已经安装的可执行程序。
Snacks 搜索以当前工作目录为范围；可用 `:cd` 切换。

## 工具

现有 Mason 安装可直接复用。`:Mason` 手动管理工具，安装语言服务后重启 Neovim。

```vim
:MasonInstall lua-language-server pyright ruff vtsls vue-language-server marksman stylua prettier shfmt
:TSInstall lua python javascript typescript tsx vue markdown markdown_inline json yaml bash html css
```

启动时不会自动下载语言服务或 parser。TypeScript 项目仍需项目自身的 TypeScript 依赖。
Vue 的 TypeScript 插件从 Mason 安装的 vue-language-server 中读取。
Snacks 文本搜索需要 `rg`，文件搜索推荐 `fd`；Git 界面快捷键需要 `lazygit`。

## 快捷键

Leader 是空格。

| 快捷键 | 功能 |
| --- | --- |
| `s` / `S` | Flash 标签跳转 / Treesitter 选择 |
| `<leader>e` | 文件浏览 |
| `<leader><space>` / `<leader>ff` | 搜索文件 |
| `<leader>/` | 搜索文本 |
| `<leader>,` | 搜索 buffer |
| `<leader>fr` | 最近文件 |
| `<S-h>` / `<S-l>` | 上一个 / 下一个 buffer |
| `<leader>bd` | 关闭 buffer |
| `<leader>xx` / `<leader>xX` | 项目 / 当前文件诊断 |
| `<leader>cs` | 当前文件符号 |
| `gd` / `gr` / `gI` / `gy` | 定义 / 引用 / 实现 / 类型定义 |
| `K` / `<leader>cr` / `<leader>ca` | 文档 / 重命名 / 代码操作 |
| `<leader>cf` | 格式化（也支持选区） |
| `<leader>gg` / `<C-/>` | Lazygit / 终端 |
| `gsa` / `gsd` / `gsr` | 添加 / 删除 / 替换包围字符 |
| `<leader>l` | 插件管理 |

## 备份与恢复

旧插件文件暂时保留；确认满意后，可用 `:Lazy clean` 清理。

`backups/before-standalone-20261013.tar.gz` 是迁移前的精简 LazyVim 配置；
`backups/before-lean-20261013.tar.gz` 是最初的完整配置。

恢复到迁移前的配置，在本目录执行：

```sh
rm lua/plugins/editor.lua lua/plugins/snacks.lua lua/plugins/lualine.lua lua/plugins/flash.lua lua/plugins/bufferline.lua
tar -xzf backups/before-standalone-20261013.tar.gz
```
