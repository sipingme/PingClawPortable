# PingClaw 便携版

用于在 U 盘上运行 PingClaw 的目录模板。将整个文件夹复制到 U 盘后，无需安装，目标是在 PingClaw 主程序实现便携模式后，**不再向本机 `~/.openclaw`、`~/.pingclaw` 写入任何数据**。

## 快速开始（macOS）

1. 从 [GitHub Releases](https://github.com/sipingme/pingClaw/releases) 下载对应芯片的 Mac 版 PingClaw。
2. 将 `PingClaw.app` 复制到本目录（与 `Start PingClaw.command` 同级）。
3. 将整个 `PingClawPortable` 文件夹复制到 U 盘（建议 **exFAT** 格式）。
4. 在 U 盘上双击 **`Start PingClaw.command`** 启动。
5. 若提示无法验证开发者（alpha 未签名）：**右键 → 打开**。

## U 盘目录结构

```text
PingClawPortable/
├── PingClaw.app                 ← 从 Release 复制（不入库）
├── Start PingClaw.command      ← macOS 启动脚本
├── Start PingClaw.bat          ← Windows 启动脚本（预留）
├── README.txt                    ← 给最终用户的说明
├── .pingclaw-portable            ← 便携模式标记文件
├── VERSION
├── data/                         ← 全部可变数据（首次运行自动创建）
│   ├── pingclaw/                 ← 应用设置、日志、设备身份
│   └── openclaw/                 ← Agent、技能、会话、工作区
└── docs/                         ← 开发文档（拷到 U 盘可选）
```

## 当前状态

| 项目 | 状态 |
|------|------|
| U 盘目录结构 | 已就绪 |
| macOS / Windows 启动脚本 | 已就绪（过渡期基于环境变量） |
| PingClaw 内置便携模式 | 规划中 — 见 [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md) |
| CI 官方便携版构建 | 规划中 |

在主仓库完成便携模式之前，启动脚本会通过 `PINGCLAW_PORTABLE` 将数据尽量指向 `data/`；部分路径仍可能触及本机，待主项目 Phase 1 完成后消除。

## 文档

- [架构与路线图](docs/ARCHITECTURE.md)
- [开发指南](docs/DEVELOPMENT.md)
- [制作 U 盘包](docs/PREPARE-USB.md)

## 相关链接

- 主项目：[sipingme/PingClaw](https://github.com/sipingme/pingClaw)
- 官网：https://claw.siping.me/
