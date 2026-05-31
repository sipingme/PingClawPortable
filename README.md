# PingClaw Portable

Portable layout for running PingClaw from a USB drive. Copy the contents of this folder to your USB stick — no installation, no writes to `~/.openclaw` or `~/.pingclaw` on the host machine (once [PingClaw portable mode](docs/ARCHITECTURE.md) is implemented in the main app).

## Quick start (macOS)

1. Download **PingClaw** for your Mac from [GitHub Releases](https://github.com/sipingme/PingClaw/releases).
2. Copy `PingClaw.app` into this folder (next to `Start PingClaw.command`).
3. Copy the whole `PingClawPortable` folder to your USB drive (exFAT recommended).
4. Double-click **`Start PingClaw.command`** on the USB drive.
5. If macOS blocks the app (unsigned alpha build): right-click → **Open**.

## Folder layout on USB

```text
PingClawPortable/
├── PingClaw.app              ← from release (not in git)
├── Start PingClaw.command    ← macOS launcher
├── Start PingClaw.bat        ← Windows launcher (future)
├── README.txt                ← end-user notes (copied to USB)
├── .pingclaw-portable        ← portable mode marker
├── VERSION
├── data/                     ← all mutable data (created on first run)
│   ├── pingclaw/             ← app settings, logs, device identity
│   └── openclaw/             ← agents, skills, sessions, workspaces
└── docs/                     ← developer documentation (optional on USB)
```

## Status

| Item | Status |
|------|--------|
| USB directory layout | Ready |
| macOS / Windows launchers | Ready (interim env-based) |
| PingClaw in-app portable mode | Planned — see [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md) |
| Official portable build from CI | Planned |

Until portable mode ships in PingClaw, launchers set `PINGCLAW_PORTABLE` and redirect data under `data/`. Some paths may still touch the host until Phase 1 of the main repo is done.

## Documentation

- [Architecture & roadmap](docs/ARCHITECTURE.md)
- [Development guide](docs/DEVELOPMENT.md)
- [Prepare USB bundle](docs/PREPARE-USB.md)

## Related

- Main app: [sipingme/PingClaw](https://github.com/sipingme/PingClaw)
- Website: https://claw.siping.me/
- Chinese readme: [README.zh-CN.md](README.zh-CN.md)
