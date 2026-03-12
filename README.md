# OpenClaw Uninstaller

彻底卸载 OpenClaw 的跨平台工具集，包含自动化脚本和 Claude Skill。

## 📦 包含文件

```
uninstall-openclaw/
├── README.md                    # 本文档
├── uninstall-openclaw.sh        # 跨平台卸载脚本
└── skill/
    └── SKILL.md                 # Claude Skill 定义
```

## 🖥️ 支持系统

- **macOS** (Intel / Apple Silicon)
- **Linux**: Ubuntu, Debian, RHEL, Fedora, CentOS, Arch, Manjaro, Alpine, openSUSE
- **Windows**: Git Bash, WSL, MSYS2, PowerShell
- **Unix**: 其他 POSIX 兼容系统

## 🚀 使用方法

### 方式 1：直接运行脚本

```bash
# 赋予执行权限（首次运行）
chmod +x uninstall-openclaw.sh

# 执行卸载
./uninstall-openclaw.sh
```

**Windows 用户**：
- Git Bash / WSL: `bash uninstall-openclaw.sh`
- PowerShell: 参考 `skill/SKILL.md` 中的 PowerShell 命令

### 方式 2：通过 Claude Code Skill

#### 安装 Skill

**方法 A：从 GitHub 一键安装（推荐）**

```bash
git clone https://github.com/wyx-scottwu/unintall-openclaw.git
cp -r unintall-openclaw/skill ~/.claude/skills/uninstall-openclaw
```

**方法 B：手动复制**

如果你已经有了本项目的文件：
```bash
cp -r skill ~/.claude/skills/uninstall-openclaw
```

**方法 C：仅安装 SKILL.md**

```bash
mkdir -p ~/.claude/skills/uninstall-openclaw
curl -o ~/.claude/skills/uninstall-openclaw/SKILL.md \
  https://raw.githubusercontent.com/wyx-scottwu/unintall-openclaw/main/skill/SKILL.md
```

#### 验证安装

```bash
ls ~/.claude/skills/uninstall-openclaw/
# 应该看到: SKILL.md
```

#### 使用

安装完成后，在 Claude Code 对话中说：
- "卸载 openclaw"
- "删除 openclaw"
- "remove openclaw"
- "uninstall openclaw"

Claude 会自动检测你的系统并执行对应的卸载流程。

#### 卸载 Skill

```bash
rm -rf ~/.claude/skills/uninstall-openclaw
```

## 🔧 卸载内容

脚本会依次执行：

1. **停止服务** — 运行 `openclaw uninstall --all`（如果 CLI 存在）
2. **清理数据** — 删除 `~/.openclaw` 和 `~/.openclaw-dev`
3. **卸载 CLI** — 自动检测并使用对应的包管理器：
   - macOS: Homebrew
   - Linux: apt / dnf / yum / pacman / apk / zypper
   - Windows: scoop / winget / choco
   - 通用: npm / pnpm / yarn
   - 兜底: 直接删除二进制文件

## ⚠️ 注意事项

- **不可逆操作**：所有数据将被永久删除，无法恢复
- **权限要求**：Linux 系统卸载可能需要 `sudo` 权限
- **Windows 建议**：在管理员权限的 PowerShell 或 WSL 中运行
- **仅清除数据**：如需保留 CLI，手动执行脚本中的步骤 1-2

## 📝 手动卸载

如果脚本无法正常工作，参考 `skill/SKILL.md` 中的详细命令，按系统手动执行。

## 🐛 问题反馈

如遇到问题，请检查：
1. 脚本是否有执行权限
2. 系统是否支持（运行 `uname -s` 查看）
3. 包管理器是否可用（如 `brew --version`）

---

**版本**: 0.1.0
**更新**: 2026-03-12
**仓库**: [github.com/wyx-scottwu/unintall-openclaw](https://github.com/wyx-scottwu/unintall-openclaw)
