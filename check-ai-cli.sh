#!/usr/bin/env bash
# ==============================================================================
#  check-ai-cli.sh — AI Code CLI 工具检测脚本（纯 Bash 实现）
#
#  用法:
#    ./check-ai-cli.sh        # 默认：仅显示本机已安装的工具
#    ./check-ai-cli.sh --list # 显示工具目录 + 已安装工具
#    ./check-ai-cli.sh --help # 显示帮助
#
#  数据来源: ai-cli-tools.csv（同目录下）
# ==============================================================================

CONFIG_FILE="$(cd "$(dirname "$0")" && pwd)/ai-cli-tools.csv"

# ── 颜色（仅终端有效）───────────────────────────────────────────────────────
if [[ -t 1 ]]; then
  RED='\033[0;31m';   GREEN='\033[0;32m';  YELLOW='\033[1;33m'
  BLUE='\033[0;34m';  CYAN='\033[0;36m';  MAGENTA='\033[0;35m'
  BOLD='\033[1m';     DIM='\033[2m';      RESET='\033[0m'
else
  RED='' GREEN='' YELLOW='' BLUE='' CYAN='' MAGENTA='' BOLD='' DIM='' RESET=''
fi

# ── 帮助信息 ────────────────────────────────────────────────────────────────
show_help() {
  cat <<EOF
${BOLD}AI CLI 工具检测脚本${RESET}

${BOLD}用法:${RESET}
  $(basename "$0") [选项]

${BOLD}选项:${RESET}
  --list      显示完整工具目录，然后扫描本机已安装工具
  --help      显示此帮助

${BOLD}模式说明:${RESET}
  默认模式仅输出本机已安装的工具（简洁）
  --list 模式先列工具目录，再扫已安装列表

${BOLD}配置说明:${RESET}
  工具数据来自: ${CONFIG_FILE}
  可编辑 CSV 文件添加/更新/禁用工具

EOF
  exit 0
}

# ── 分隔线 ────────────────────────────────────────────────────────────────
div() { echo -e "${DIM}──────────────────────────────────────────────────────────────${RESET}"; }
mdiv() { echo -e "${DIM}══════════════════════════════════════════════════════════════${RESET}"; }

# ── 打印一行目录 ────────────────────────────────────────────────────────────
# $1=序号  $2=名称  $3=命令  $4=来源
crow() {
  printf "  ${DIM}%-3s${RESET}  ${BOLD}%-20s${RESET}  ${CYAN}%-16s${RESET}  ${DIM}%s${RESET}\n" "$1" "$2" "$3" "$4"
}

# ── 打印已安装工具一行 ─────────────────────────────────────────────────────
# $1=名称  $2=版本  $3=路径
irow() {
  printf "  ${GREEN}✅${RESET} ${BOLD}%-20s${RESET}  ${CYAN}%-30s${RESET}  ${DIM}%s${RESET}\n" "$1" "$2" "$3"
}

# ── 获取版本号 ─────────────────────────────────────────────────────────────
ver() {
  local cmd="$1" arg="$2" out

  if [[ "$arg" == "COPILOT" ]]; then
    local ev
    ev=$(gh extension list 2>/dev/null | grep -i 'copilot' | awk '{print $NF}' | head -1)
    if [[ -n "$ev" ]]; then
      echo "copilot ext v${ev}"
    elif gh copilot --version &>/dev/null 2>&1; then
      gh copilot --version 2>/dev/null | head -1
    else
      echo "gh 已安装"
    fi
    return
  fi

  # 直接运行，不设超时，避免 macOS timeout 命令兼容问题
  out=$("$cmd" "$arg" 2>&1 \
    | grep -v -i '^\s*warn' \
    | grep -v 'https\?://' \
    | grep -v '^$' \
    | head -2 | tr '\n' ' ' \
    | sed 's/[[:space:]]*$//' \
    | sed 's/\r$//') || true

  # 清洗控制字符
  out=$(echo "$out" | LC_ALL=C sed 's/\r//g' | tr -d '\r')

  [[ -n "$out" ]] && echo "${out:0:60}" || echo "—"
}

# ── 解析 CSV 过滤某分类的所有工具 ─────────────────────────────────────────
# 输出到全局数组 TOOLS[]
get_tools_by_cat() {
  local cat="$1"
  TOOLS=()
  while IFS= read -r line; do
    # 跳过空行和注释
    [[ -z "$line" || "$line" =~ ^[[:space:]]*# ]] && continue
    # CSV: category,name,cmd,ver_arg,company
    IFS=',' read -r c name cmd arg co <<< "$line"
    [[ "$c" == "$cat" ]] && TOOLS+=("$name|$cmd|$arg|$co")
  done < "$CONFIG_FILE"
}

# ── 解析所有工具（三个分类合并） ───────────────────────────────────────────
get_all_tools() {
  ALL_TOOLS=()
  while IFS= read -r line; do
    [[ -z "$line" || "$line" =~ ^[[:space:]]*# ]] && continue
    IFS=',' read -r c name cmd arg co <<< "$line"
    ALL_TOOLS+=("$name|$cmd|$arg|$co")
  done < "$CONFIG_FILE"
}

# ── 主函数 ────────────────────────────────────────────────────────────────
main() {
  local mode="default"
  while [[ $# -gt 0 ]]; do
    case "$1" in
      --list) mode="list"; shift ;;
      --help|-h) show_help ;;
      *) echo -e "${RED}未知选项: $1${RESET}"; show_help ;;
    esac
  done

  # 全局工具数组
  declare -a TOOLS=()
  declare -a ALL_TOOLS=()

  clear 2>/dev/null || true

  echo ""
  echo -e "  ${BOLD}${CYAN}🤖  AI CLI 工具检测 By Honsen ${RESET}"
  echo -e "  ${DIM}检测时间: $(date '+%Y-%m-%d %H:%M:%S')   环境: $(uname -s) $(uname -m)${RESET}"
  echo ""

  # ══ --list 模式：先显示工具目录 ══════════════════════════════════════════
  if [[ "$mode" == "list" ]]; then
    local cat_names=("国际主流" "国内工具" "通用/开源")
    local cat_ids=("intl" "cn" "general")
    local cat_icons=("🌍" "🇨🇳" "🔧")
    local cat_colors=("$BLUE" "$MAGENTA" "$YELLOW")

    echo ""
    mdiv
    echo -e "  ${BOLD}${CYAN}📋  AI Code CLI 工具目录${RESET}"
    echo -e "  ${DIM}数据来源: $(basename "$CONFIG_FILE")${RESET}"
    mdiv

    local idx=1
    for i in 0 1 2; do
      echo ""
      echo -e "  ${BOLD}${cat_colors[$i]}${cat_icons[$i]}  ${cat_names[$i]}${RESET}"
      div
      printf "  ${BOLD}%-3s  %-20s  %-16s  %s${RESET}\n" "#" "工具名称" "命令" "公司 / 来源"
      div

      get_tools_by_cat "${cat_ids[$i]}"
      for entry in "${TOOLS[@]}"; do
        IFS='|' read -r name cmd _ co <<< "$entry"
        crow "$idx" "$name" "$cmd" "$co"
        idx=$(( idx + 1 ))
      done
    done

    echo ""
    echo -e "  ${DIM}正在扫描本机已安装工具...${RESET}"
  else
    echo -e "  ${DIM}正在扫描本机已安装工具...${RESET}"
  fi

  # ══ 扫描已安装工具 ══════════════════════════════════════════════════════
  echo ""
  mdiv

  # 统计已安装数量
  local count=0
  get_all_tools
  for entry in "${ALL_TOOLS[@]}"; do
    IFS='|' read -r name cmd arg _ <<< "$entry"
    command -v "$cmd" &>/dev/null 2>&1 && count=$(( count + 1 ))
  done

  echo -e "  ${BOLD}${GREEN}✅  本机已安装的 AI CLI 工具${RESET}  ${DIM}(共 $count 款)${RESET}"
  div

  if [[ $count -eq 0 ]]; then
    echo -e "  ${YELLOW}未检测到任何 AI CLI 工具${RESET}"
    echo ""
    echo -e "  ${DIM}推荐快速安装:${RESET}"
    echo -e "  ${DIM}  • Claude Code:  npm install -g @anthropic-ai/claude-code${RESET}"
    echo -e "  ${DIM}  • Gemini CLI:   npm install -g @google/gemini-cli${RESET}"
    echo -e "  ${DIM}  • Aider:        pip install aider-chat${RESET}"
    echo -e "  ${DIM}  • Ollama:       brew install ollama${RESET}"
  else
    printf "  ${BOLD}%-22s  %-30s  %s${RESET}\n" "工具" "版本" "路径"
    div

    for entry in "${ALL_TOOLS[@]}"; do
      IFS='|' read -r name cmd arg _ <<< "$entry"
      if command -v "$cmd" &>/dev/null 2>&1; then
        local path
        path=$(command -v "$cmd")
        local version
        version=$(ver "$cmd" "$arg")
        irow "$name" "${version:0:28}" "$path"
      fi
    done
  fi

  echo ""
  mdiv
  echo ""
}

main "$@"
