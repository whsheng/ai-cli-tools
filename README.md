# AI CLI Checker

> 一行命令，快速检测当前电脑环境中安装了哪些 AI Code CLI 工具。

![Platform](https://img.shields.io/badge/platform-macOS%20%7C%20Linux%20%7C%20Windows%20(WSL)-brightgreen)
![Bash](https://img.shields.io/badge/bash-3.2%2B-blue)
![License](https://img.shields.io/badge/license-MIT-green)

## 功能特点

- **纯 Bash 实现** — 无 Python、无 Node.js、无任何外部依赖，解压即用
- **26 款工具覆盖** — 国际主流 + 国内工具 + 通用开源，分类清晰
- **双模式运行** — 默认模式仅显示已安装工具，`--list` 模式展示完整工具目录
- **彩色输出** — 终端下友好的颜色区分，路径、版本一目了然
- **易于扩展** — 工具信息存在 CSV 文件中，添加新工具无需修改脚本

## 快速开始

### 下载

```bash
git clone https://github.com/YOUR_USERNAME/ai-cli-checker.git
cd ai-cli-checker
```

### 运行

**默认模式** — 仅扫描并显示本机已安装的工具：

```bash
./check-ai-cli.sh
```

**完整模式** — 先显示所有已知工具目录，再扫描已安装列表：

```bash
./check-ai-cli.sh --list
```

**查看帮助：**

```bash
./check-ai-cli.sh --help
```

## 输出示例

### 默认模式

```
  🤖  AI CLI 工具检测
  检测时间: 2026-03-20 11:35:18   环境: Darwin arm64

  正在扫描本机已安装工具...

══════════════════════════════════════════════════════════════
  ✅  本机已安装的 AI CLI 工具  (共 6 款)
──────────────────────────────────────────────────────────────
  工具                  版本                          路径
──────────────────────────────────────────────────────────────
  ✅ Claude Code           2.0.61 (Claude Code)            /usr/local/bin/claude
  ✅ Gemini CLI            0.16.0                          /usr/local/bin/gemini
  ✅ GitHub Copilot CLI    gh 已安装                    /usr/local/bin/gh
  ✅ OpenCode              1.1.30                          /usr/local/bin/opencode
  ✅ Kimi CLI              kimi, version 1.12.0            ~/.local/bin/kimi
  ✅ Qwen CLI              0.12.6                          /usr/local/bin/qwen
══════════════════════════════════════════════════════════════
```

### `--list` 模式

```
  📋  AI Code CLI 工具目录
  数据来源: ai-cli-tools.csv

  🌍  国际主流
  #    工具名称          命令            公司 / 来源
  1    Claude Code           claude            Anthropic
  2    Gemini CLI            gemini            Google
  ...

  🇨🇳  国内工具
  11   Kimi CLI              kimi              月之暗面
  12   Qwen Code             qwen-code         阿里 通义千问
  ...

  🔧  通用/开源
  18   aichat                aichat            通用 AI 聊天 CLI（开源）
  ...

  ✅  本机已安装的 AI CLI 工具  (共 6 款)
  ...
```

## 工具目录（当前版本收录）

| 分类 | 工具 | 命令 | 公司 / 来源 |
|------|------|------|------------|
| 🌍 国际主流 | Claude Code | `claude` | Anthropic |
| 🌍 国际主流 | Gemini CLI | `gemini` | Google |
| 🌍 国际主流 | OpenAI Codex CLI | `codex` | OpenAI |
| 🌍 国际主流 | GitHub Copilot CLI | `gh` | GitHub / Microsoft |
| 🌍 国际主流 | Aider | `aider` | 开源 (Paul Gauthier) |
| 🌍 国际主流 | Goose CLI | `goose` | Block / Square 开源 |
| 🌍 国际主流 | Amp Code | `amp` | Sourcegraph |
| 🌍 国际主流 | Grok CLI | `grok` | xAI |
| 🌍 国际主流 | Cursor CLI | `cursor` | Cursor / Anysphere |
| 🌍 国际主流 | OpenCode | `opencode` | 开源 |
| 🇨🇳 国内工具 | Kimi CLI | `kimi` | 月之暗面 |
| 🇨🇳 国内工具 | Qwen Code | `qwen-code` | 阿里 通义千问 |
| 🇨🇳 国内工具 | Qwen CLI | `qwen` | 阿里 通义千问 |
| 🇨🇳 国内工具 | CodeBuddy CLI | `codebuddy` | 腾讯 CodeBuddy |
| 🇨🇳 国内工具 | DeepSeek CLI | `deepseek` | 深度求索 DeepSeek |
| 🇨🇳 国内工具 | Trae CLI | `trae` | 字节跳动 |
| 🇨🇳 国内工具 | Baidu Comate | `comate` | 百度文心 |
| 🔧 通用/开源 | aichat | `aichat` | 通用 AI 聊天 CLI |
| 🔧 通用/开源 | ShellGPT | `sgpt` | OpenAI 驱动 shell 助手 |
| 🔧 通用/开源 | LLM | `llm` | Simon Willison 多模型 CLI |
| 🔧 通用/开源 | Fabric | `fabric` | AI 增强框架 |
| 🔧 通用/开源 | AI Shell | `ai` | 自然语言转 shell 命令 |
| 🔧 通用/开源 | Warp Terminal | `warp` | AI 增强终端 |
| 🔧 通用/开源 | Shell Genie | `shell-genie` | 自然语言 shell 命令 |
| 🔧 通用/开源 | Open Interpreter | `interpreter` | 代码执行 AI 助手 |
| 🔧 通用/开源 | Ollama | `ollama` | 本地 LLM 运行器 |

## 项目结构

```
ai-cli-checker/
├── check-ai-cli.sh      # 主脚本（纯 Bash）
├── ai-cli-tools.csv     # 工具列表配置文件
└── README.md            # 本文件
```

## 添加新工具

编辑 `ai-cli-tools.csv`，追加一行，格式：

```
category,显示名称,命令,版本参数,公司/来源
```

示例：

```
intl,New AI CLI,newai,--version,某公司
cn,国产新工具,newtool,--version,国内公司
general,开源助手,ossai,--version,开源社区
```

`category` 可选值：`intl`（国际主流）、`cn`（国内工具）、`general`（通用/开源）。

`版本参数`通常为 `--version`，GitHub Copilot CLI 使用 `COPILOT`。

## 兼容性

- ✅ macOS（Bash 3.2+）
- ✅ Linux（Bash 4.0+）
- ✅ Windows WSL（Bash on Ubuntu/Debian）

## License

MIT
