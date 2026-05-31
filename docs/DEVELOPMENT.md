# Development

## Prerequisites

- PingClaw release or local build (`PingClaw.app` / `PingClaw.exe`)
- macOS: Terminal permission to run `.command` scripts
- USB formatted as **exFAT** (Mac + Windows) or **APFS** (Mac only)

## Local test without USB

```bash
cd /path/to/PingClawPortable

# 1. Place PingClaw.app in this folder (from pingClaw release or build)
# cp -R ../pingClaw/release/mac-arm64/PingClaw.app .

# 2. Run launcher
./启动\ PingClaw.command
```

Verify `data/pingclaw` and `data/openclaw` are created **here**, not under `$HOME`.

## Prepare USB bundle

See [PREPARE-USB.md](PREPARE-USB.md).

## Sync version with pingClaw

When cutting a portable release, update `VERSION` to match the bundled PingClaw tag, e.g. `0.5.0-alpha.1`.

## Future: automated assembly

A script in `pingClaw` (or here) will:

1. Download release artifact
2. Extract app into `PingClawPortable/`
3. Copy launchers + markers
4. Zip as `PingClawPortable-<version>-mac-arm64.zip`

Placeholder: `scripts/assemble-macos.sh` (manual steps for now).

## Contributing to portable mode

Implementation work belongs in **pingClaw** (`PortableRuntime`, tests, CI). This repo only tracks the USB-facing layout and launchers.

When adding a launcher env var, document it in:

- `docs/ARCHITECTURE.md`
- Comments at top of `启动 PingClaw.command` / `启动 PingClaw.bat`
