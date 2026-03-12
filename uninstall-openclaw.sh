#!/usr/bin/env sh
# uninstall-openclaw.sh — 彻底卸载 OpenClaw（数据 + CLI）
# 支持系统：macOS / Linux (Ubuntu/Debian/RHEL/Arch/Alpine) / Unix / Windows (Git Bash/WSL/MSYS2)

set -e

# ── 检测操作系统 ────────────────────────────────────────────────
detect_os() {
  case "$(uname -s 2>/dev/null)" in
    Darwin)   echo "macos" ;;
    Linux)
      if grep -qi microsoft /proc/version 2>/dev/null; then
        echo "wsl"
      else
        echo "linux"
      fi
      ;;
    MINGW*|MSYS*|CYGWIN*)  echo "windows_bash" ;;
    *)
      # fallback：检查 Windows 特有环境变量
      if [ -n "$WINDIR" ] || [ -n "$SystemRoot" ]; then
        echo "windows_bash"
      else
        echo "unknown"
      fi
      ;;
  esac
}

OS=$(detect_os)
echo "==> 检测到系统: $OS"

# ── 数据目录（各系统差异） ──────────────────────────────────────
case "$OS" in
  macos|linux|wsl)
    DATA_DIRS="$HOME/.openclaw $HOME/.openclaw-dev"
    ;;
  windows_bash)
    # Git Bash / MSYS2 / WSL 下 Windows 用户目录
    WIN_HOME=$(cmd.exe /c "echo %USERPROFILE%" 2>/dev/null | tr -d '\r')
    DATA_DIRS="$HOME/.openclaw $HOME/.openclaw-dev"
    WIN_DATA_DIRS="$WIN_HOME\\.openclaw $WIN_HOME\\.openclaw-dev"
    ;;
  *)
    DATA_DIRS="$HOME/.openclaw $HOME/.openclaw-dev"
    ;;
esac

# ── Step 1: 停止服务并用内置命令卸载 ──────────────────────────
echo ""
echo "==> [1/3] 卸载 OpenClaw 服务和数据..."
if command -v openclaw >/dev/null 2>&1; then
  openclaw uninstall --all --non-interactive --yes
  echo "    服务和数据已清除"
else
  echo "    openclaw 命令未找到，跳过内置卸载"
fi

# ── Step 2: 清理残留目录 ───────────────────────────────────────
echo ""
echo "==> [2/3] 清理残留数据目录..."
for dir in $DATA_DIRS; do
  if [ -d "$dir" ]; then
    rm -rf "$dir"
    echo "    已删除: $dir"
  fi
done

# Windows 原生目录（仅 Git Bash / MSYS2）
if [ "$OS" = "windows_bash" ] && [ -n "$WIN_DATA_DIRS" ]; then
  for dir in $WIN_DATA_DIRS; do
    cmd.exe /c "if exist \"$dir\" rmdir /s /q \"$dir\"" 2>/dev/null && echo "    已删除(Windows): $dir" || true
  done
fi

# ── Step 3: 卸载 CLI ───────────────────────────────────────────
echo ""
echo "==> [3/3] 卸载 CLI..."

uninstall_cli() {
  # Homebrew（macOS / Linux）
  if command -v brew >/dev/null 2>&1; then
    if brew list --cask openclaw >/dev/null 2>&1; then
      brew uninstall --cask openclaw && return
    elif brew list openclaw >/dev/null 2>&1; then
      brew uninstall openclaw && return
    fi
  fi

  # npm
  if command -v npm >/dev/null 2>&1 && npm list -g openclaw >/dev/null 2>&1; then
    npm uninstall -g openclaw && return
  fi

  # pnpm
  if command -v pnpm >/dev/null 2>&1 && pnpm list -g openclaw >/dev/null 2>&1; then
    pnpm remove -g openclaw && return
  fi

  # yarn
  if command -v yarn >/dev/null 2>&1 && yarn global list 2>/dev/null | grep -q openclaw; then
    yarn global remove openclaw && return
  fi

  # apt（Debian / Ubuntu）
  if command -v apt-get >/dev/null 2>&1 && dpkg -l openclaw >/dev/null 2>&1; then
    sudo apt-get remove -y openclaw && return
  fi

  # dnf / yum（RHEL / Fedora / CentOS）
  if command -v dnf >/dev/null 2>&1 && dnf list installed openclaw >/dev/null 2>&1; then
    sudo dnf remove -y openclaw && return
  elif command -v yum >/dev/null 2>&1 && yum list installed openclaw >/dev/null 2>&1; then
    sudo yum remove -y openclaw && return
  fi

  # pacman（Arch / Manjaro）
  if command -v pacman >/dev/null 2>&1 && pacman -Q openclaw >/dev/null 2>&1; then
    sudo pacman -R --noconfirm openclaw && return
  fi

  # apk（Alpine）
  if command -v apk >/dev/null 2>&1 && apk info openclaw >/dev/null 2>&1; then
    sudo apk del openclaw && return
  fi

  # zypper（openSUSE）
  if command -v zypper >/dev/null 2>&1 && zypper se --installed-only openclaw >/dev/null 2>&1; then
    sudo zypper remove -y openclaw && return
  fi

  # Windows：scoop / winget / choco（通过 PowerShell，仅 Git Bash / WSL）
  if [ "$OS" = "windows_bash" ]; then
    if command -v scoop >/dev/null 2>&1; then
      scoop uninstall openclaw 2>/dev/null && return
    fi
    powershell.exe -Command "winget uninstall openclaw" 2>/dev/null && return
    powershell.exe -Command "choco uninstall openclaw -y" 2>/dev/null && return
  fi

  # 直接删除二进制（兜底）
  echo "    未找到包管理器安装记录，直接删除二进制..."
  for bin in \
    /opt/homebrew/bin/openclaw \
    /usr/local/bin/openclaw \
    /usr/bin/openclaw \
    /usr/local/sbin/openclaw \
    "$HOME/.local/bin/openclaw" \
    "$HOME/bin/openclaw"; do
    if [ -f "$bin" ]; then
      rm -f "$bin" && echo "    已删除: $bin"
    fi
  done
}

uninstall_cli

# ── 验证 ───────────────────────────────────────────────────────
echo ""
if command -v openclaw >/dev/null 2>&1; then
  echo "[!] openclaw 仍可访问，请手动检查: $(which openclaw)"
else
  echo "[✓] OpenClaw 已彻底卸载"
fi
