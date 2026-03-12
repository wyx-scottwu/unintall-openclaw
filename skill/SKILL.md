---
name: uninstall-openclaw
description: 彻底卸载 OpenClaw，包括服务、数据目录和 CLI 程序。支持 macOS、Linux、Windows、Unix 等主流系统。当用户说"卸载 openclaw"、"删除 openclaw"、"remove openclaw"、"uninstall openclaw" 时触发。
---

# Uninstall OpenClaw

彻底卸载 OpenClaw，包括所有服务、数据和 CLI。支持跨平台：macOS、Linux (Ubuntu/Debian/RHEL/Arch/Alpine)、Windows (Git Bash/WSL/PowerShell)、Unix。

## 检测系统

首先检测操作系统类型：
- macOS: `uname -s` 返回 `Darwin`
- Linux: `uname -s` 返回 `Linux`
- WSL: Linux + `/proc/version` 包含 `microsoft`
- Windows Git Bash: `uname -s` 返回 `MINGW*` / `MSYS*` / `CYGWIN*`

## 步骤

### 1. 停止并卸载服务和数据

如果 CLI 存在，运行内置卸载命令：
```bash
openclaw uninstall --all --non-interactive --yes
```

### 2. 清理残留目录

**Unix-like (macOS/Linux/WSL)**:
```bash
rm -rf ~/.openclaw ~/.openclaw-dev
```

**Windows (Git Bash/PowerShell)**:
```powershell
Remove-Item -Recurse -Force "$env:USERPROFILE\.openclaw", "$env:USERPROFILE\.openclaw-dev" -ErrorAction SilentlyContinue
```

### 3. 卸载 CLI

按系统和包管理器尝试：

**macOS**:
- Homebrew: `brew uninstall --cask openclaw` 或 `brew uninstall openclaw`
- npm/pnpm/yarn: 见下方

**Linux (Ubuntu/Debian)**:
- apt: `sudo apt-get remove -y openclaw`
- npm/pnpm/yarn: 见下方

**Linux (RHEL/Fedora/CentOS)**:
- dnf: `sudo dnf remove -y openclaw`
- yum: `sudo yum remove -y openclaw`

**Linux (Arch/Manjaro)**:
- pacman: `sudo pacman -R --noconfirm openclaw`

**Linux (Alpine)**:
- apk: `sudo apk del openclaw`

**Linux (openSUSE)**:
- zypper: `sudo zypper remove -y openclaw`

**Windows**:
- scoop: `scoop uninstall openclaw`
- winget: `winget uninstall openclaw`
- choco: `choco uninstall openclaw -y`
- npm/pnpm/yarn: 见下方

**通用（npm/pnpm/yarn）**:
- npm: `npm uninstall -g openclaw`
- pnpm: `pnpm remove -g openclaw`
- yarn: `yarn global remove openclaw`

**兜底（直接删除二进制）**:
```bash
# Unix-like
rm -f /opt/homebrew/bin/openclaw /usr/local/bin/openclaw /usr/bin/openclaw ~/.local/bin/openclaw ~/bin/openclaw

# Windows (PowerShell)
Remove-Item "$env:LOCALAPPDATA\Programs\openclaw\openclaw.exe" -ErrorAction SilentlyContinue
```

### 4. 验证

```bash
which openclaw  # 或 where openclaw (Windows)
```
确认输出 `not found` 或无结果。

## 注意

- 所有步骤均为不可逆操作，执行前向用户确认
- 如果用户只想清除数据而保留 CLI，仅执行步骤 1 和 2
- Windows 用户建议在 PowerShell (管理员) 或 WSL 中运行
- 如果 `openclaw uninstall` 报错（CLI 已不存在），跳过步骤 1，直接清理目录和 CLI
