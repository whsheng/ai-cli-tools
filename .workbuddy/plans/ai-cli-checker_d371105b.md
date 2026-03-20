---
name: ai-cli-checker
overview: 编写一个 Shell 脚本，检测当前电脑上安装了哪些 AI Code CLI 工具，支持 20+ 主流工具，输出彩色报告
todos:
  - id: explore-workspace
    content: 使用[subagent:code-explorer]探索工作区结构和现有脚本模式
    status: completed
  - id: create-script-structure
    content: 创建check-ai-cli.sh脚本基本结构，包含shebang、注释和函数定义
    status: completed
    dependencies:
      - explore-workspace
  - id: implement-tool-lists
    content: 实现三大类AI CLI工具列表定义和彩色输出系统
    status: completed
    dependencies:
      - create-script-structure
  - id: implement-detection-logic
    content: 实现命令检测逻辑和版本获取功能
    status: completed
    dependencies:
      - implement-tool-lists
  - id: add-statistics-feature
    content: 添加统计功能和格式化输出
    status: completed
    dependencies:
      - implement-detection-logic
  - id: test-and-permissions
    content: 测试脚本功能并设置执行权限
    status: completed
    dependencies:
      - add-statistics-feature
---

## 产品概述

创建一个bash脚本，用于快速检测当前电脑环境中安装了哪些AI Code CLI工具。

## 核心功能

- 检测市面上的主流AI Code CLI工具是否已安装
- 使用命令检测和版本获取功能，通过`command -v <cmd>`检测工具是否存在，通过`<cmd> --version`获取版本号
- 按类别分组显示检测结果，包括国际主流工具、国内工具和其他工具三大类
- 彩色输出显示状态：已安装工具显示绿色✅标记和版本号，未安装工具显示红色❌标记
- 统计已安装和未安装的工具数量，提供安装情况概览
- 脚本可直接运行，支持`bash check-ai-cli.sh`或`./check-ai-cli.sh`两种执行方式

## 技术栈选择

- **脚本语言**: Bash shell script
- **输出处理**: ANSI转义码实现彩色输出
- **兼容性**: 支持macOS (darwin) 和 Linux 系统
- **检测方法**: 使用标准shell命令进行工具检测

## 实现方案

### 核心实现策略

脚本将按照以下步骤工作：

1. **工具列表定义**：基于调研结果定义三大类AI CLI工具列表

- 国际主流工具：claude、gemini、codex、aider、goose、amp、grok、cursor、opencode
- 国内工具：kimi、qwen-code、codebuddy、deepseek、trae
- 其他工具：aichat、shell-genie、sgpt、llm、fabric、ai、warp、continue
- 特殊处理：gh（通过`gh copilot --help`检测）

2. **检测机制**：

- 使用`command -v <command>`检测命令是否存在
- 如果存在，尝试运行`<command> --version`获取版本信息
- 特殊命令处理（如GitHub Copilot CLI使用`gh copilot --help`）
- 版本获取失败时显示"unknown version"

3. **彩色输出**：

- 使用ANSI转义码实现跨平台彩色输出
- 绿色✅表示已安装，红色❌表示未安装
- 不同类别使用不同的标题颜色区分

4. **统计功能**：

- 实时统计每个类别的已安装/未安装数量
- 汇总全局统计数据

## 执行注意事项

1. **兼容性处理**：确保脚本在macOS和Linux上都能正常工作
2. **错误处理**：版本获取命令可能失败，需要优雅处理
3. **特殊命令**：GitHub Copilot CLI使用`gh copilot`子命令而非单独的可执行文件
4. **输出格式**：保持输出整齐美观，对齐工具名称和状态
5. **性能优化**：检测过程中不需要外部依赖，仅使用shell内置命令

## 目录结构

```
/Users/whsheng/WorkBuddy/20260320103709/
└── check-ai-cli.sh  # [NEW] AI CLI工具检测脚本。实现AI Code CLI工具的自动检测功能，包含三大类别工具列表、彩色输出、版本检测和统计功能。脚本需添加执行权限，使用标准的shebang（#!/bin/bash）和跨平台兼容的彩色输出实现。
```

## 关键代码结构

### 主要数据结构

- 工具数组定义：使用Bash数组存储不同类别的工具列表
- 颜色常量：定义ANSI颜色代码用于彩色输出
- 统计变量：存储已安装和未安装计数

### 核心函数

1. `check_command()`: 检测单个命令是否存在并获取版本
2. `print_section()`: 打印类别标题
3. `print_result()`: 格式化输出单个工具的检测结果
4. `print_summary()`: 打印统计摘要

## 代理扩展

### 子代理

- **code-explorer**
- 目的：用于在创建计划前探索现有项目结构和相关脚本模式
- 预期结果：了解当前工作区的目录结构和已有脚本的组织方式，确保新脚本与现有模式一致