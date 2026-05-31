# Development

## Prerequisites

- PingClaw release or local build (`PingClaw.app` / `PingClaw.exe`)
- macOS: Terminal permission to run `.command` scripts
- USB formatted as **exFAT** (Mac + Windows) or **APFS** (Mac only)

## Local test without USB

```bash
cd /path/to/PingClawPortable

# 1. Place PingClaw.app in this folder (from PingClaw release or build)
# cp -R ../PingClaw/release/mac-arm64/PingClaw.app .

# 2. Run launcher
./Start\ PingClaw.command
```

Verify `data/pingclaw` and `data/openclaw` are created **here**, not under `$HOME`.

## Prepare USB bundle

See [PREPARE-USB.md](PREPARE-USB.md).

## Sync version with PingClaw

When cutting a portable release, update `VERSION` to match the bundled PingClaw tag, e.g. `0.5.0-alpha.1`.

## Future: automated assembly

A script in `PingClaw` (or here) will:

1. Download release artifact
2. Extract app into `PingClawPortable/`
3. Copy launchers + markers
4. Zip as `PingClawPortable-<version>-mac-arm64.zip`

Placeholder: `scripts/assemble-macos.sh` (manual steps for now).

## Contributing to portable mode

Implementation work belongs in **PingClaw** (`PortableRuntime`, tests, CI). This repo only tracks the USB-facing layout and launchers.

When adding a launcher env var, document it in:

- `docs/ARCHITECTURE.md`
- Comments at top of `Start PingClaw.command` / `Start PingClaw.bat`
