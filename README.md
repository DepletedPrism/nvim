# 个人 Neovim 配置

基于 [NvChad](https://github.com/NvChad/starter) 和 lazy.nvim 的可复用 Lua 配置。

## 外部依赖

- Git
- C++ LSP 依赖 `clice`
- Treee-sitter parser 需要 C 编译器和 `tree-sitter` CLI
- Telescope 文本搜索需要 `rg`
- Markdown 预览需要 Node.js 和 `npx`
- Python 需要 PATH 中的 `ruff`、`pyright-langserver`（npm 包 `pyright`，需要 Node.js）和 `fd` 或 `fdfind`

## 使用

- 将仓库克隆到 `~/.config/nvim`（或 `$XDG_CONFIG_HOME/nvim`），启动 `nvim`。运行 `:Lazy restore` 恢复已提交的插件版本，再用 `:TSInstallAll` 安装配置中的 parser。
- 关闭插件更新检查。有意升级时运行 `:Lazy update`，检查并提交 `lazy-lock.json`；外部工具和 parser 单独管理。
- 打开目录时创建带文件树的工作区；C/C++ 使用 clice，另启用 NvChad 的 Lua、HTML 和 CSS 支持。clice 原生补全与 nvim-cmp 同时保留。
- 在 Markdown 缓冲区运行 `:MarkdownPreview`，用默认浏览器打开实时预览。用 `:MarkdownPreviewStop` 停止预览。预览地址可在 `:messages` 中查看。
- 打开 Python 文件后运行 `:VenvSelect` 选择解释器。选择按项目保存，Pyright 和之后新开的 Neovim 终端会使用选中的环境。
- Python 用 `<leader>fm` 格式化，用 `gra` 打开 Ruff 的快速修复和整理 import 操作。

## VSCode 功能迁移

按此前 Windows / WSL 扩展清单合并记录。完成表示所列日常功能已接入并验证，部分表示仍有缺口，待办表示尚未接入或验证；待办方案仅供后续选型参考。

| 原扩展 / 功能 | 状态 | 当前替代 / 后续方案 |
| --- | --- | --- |
| VSCodeVim | 完成 | Neovim 原生模态编辑，沿用 NvChad 映射 |
| Remote WSL | 完成 | 在 WSL 终端直接运行 Neovim |
| clice / clangd：C/C++ 语言服务 | 完成 | clice + 内置 LSP；已验证补全、诊断和定义跳转 |
| C/C++（cpptools） | 部分 | 语言服务已用 clice；调试待接入 [nvim-dap](https://github.com/mfussenegger/nvim-dap) + [lldb-dap](https://lldb.llvm.org/use/lldbdap.html) |
| Python / Pylance | 完成 | Pyright 提供补全、悬停和跳转，默认 `typeCheckingMode = "off"` |
| Python Environments | 完成 | [venv-selector.nvim](https://github.com/linux-cultist/venv-selector.nvim)，为 Pyright 和新开的终端选择环境 |
| Python Debugger | 待办 | [nvim-dap-python](https://github.com/mfussenegger/nvim-dap-python) + debugpy |
| Ruff | 完成 | [Ruff LSP](https://docs.astral.sh/ruff/editors/setup/) 检查、修复及整理 import，Conform 调用 Ruff 格式化 |
| rust-analyzer | 待办 | [rust-analyzer](https://rust-analyzer.github.io/book/other_editors.html) + 内置 LSP |
| CMake Tools | 待办 | [cmake-tools.nvim](https://github.com/Civitasv/cmake-tools.nvim)，接入配置、构建和运行 |
| XMake | 待办 | [xmake.nvim](https://github.com/Mythos-404/xmake.nvim)，接入构建、运行和编译数据库生成 |
| YAML | 待办 | [yaml-language-server](https://github.com/redhat-developer/yaml-language-server)，配置 Schema 关联 |
| Even Better TOML | 待办 | [Taplo LSP](https://taplo.tamasfe.dev/cli/usage/language-server.html) |
| Dependi | 待办 | Rust 可用 [crates.nvim](https://github.com/saecki/crates.nvim)，其他语言使用包管理工具；多语言统一界面和安全检查仍有缺口 |
| Nsight VSCode Edition | 待办 | [cuda-gdb](https://docs.nvidia.com/cuda/cuda-gdb/) CLI；GPU 调试界面及 WSL 限制需单独验证，普通 C++ DAP 不代表覆盖 Nsight |
| Remote SSH / SSH Edit / Remote Explorer | 待办 | 远端运行 Neovim + SSH / tmux；验证文件访问和端口转发流程 |
| Dev Containers | 待办 | 在容器内运行 Neovim 与 clice，复用已有 Dev Container 的工具链和编译数据库 |
| Markdown All in One / Preview Enhanced / Mermaid | 部分 | [markdown-preview.nvim](https://github.com/iamcco/markdown-preview.nvim) 提供实时浏览器预览、KaTeX、Mermaid 和滚动同步。编辑辅助和导出待接入 |
| ESLint | 待办 | [ESLint LSP](https://github.com/neovim/nvim-lspconfig/blob/master/lsp/eslint.lua) |
| 语法高亮：Lex、Yash、Rust Syntax、Shader、Stylus、EJS、RISC-V、CMake | 部分 | 内置语法覆盖部分语言；补齐对应 parser / 语法文件并逐语言验证，尤其是专有指令 |

## 扩展

| 路径 | 职责 |
| --- | --- |
| `init.lua` | 启动顺序 |
| `lua/plugins/` | 插件声明和加载钩子 |
| `lua/config/` | 选项、映射、自动命令、LSP 初始化和插件管理器 |
| `lua/chadrc.lua` | NvChad 主题和界面 |
| `after/lsp/<server>.lua` | nvim-lspconfig 默认配置的通用覆盖 |

工具路径、编译参数和项目临时修复不放进本仓库。优先使用项目自身的 `clice.toml`、`compile_commands.json` 等配置。Neovim 专属覆盖放在项目的 `.nvim.lua`，从该目录启动 Neovim；已启用 `exrc`，阅读文件后再接受 Neovim 的信任提示。LSP 覆盖需限定到该项目的 root，本机专用文件由项目自己的 Git 忽略规则排除。

## 检查

```sh
stylua --check .
nvim --headless '+qa'
```

另检查 `nvim`、`nvim <file>` 和 `nvim <directory>` 的交互行为。LSP 改动使用真实服务器检查 `:checkhealth vim.lsp`、诊断、补全与跳转。
