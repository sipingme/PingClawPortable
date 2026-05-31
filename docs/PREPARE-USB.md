# Prepare USB bundle

## macOS (Apple Silicon or Intel)

1. **Format USB** (optional): Disk Utility → Erase → **exFAT** → name e.g. `PingClaw`.

2. **Get PingClaw.app**
   - Download from https://github.com/sipingme/pingClaw/releases
   - arm64 Mac: `PingClaw-*-mac-arm64.dmg`
   - Intel Mac: `PingClaw-*-mac-x64.dmg`
   - Open DMG, drag `PingClaw.app` out.

3. **Assemble folder**
   ```bash
   cp -R /path/to/PingClawPortable /Volumes/PingClaw/
   cp -R /path/to/PingClaw.app /Volumes/PingClaw/PingClawPortable/
   ```

4. **Make launcher executable** (if needed)
   ```bash
   chmod +x "/Volumes/PingClaw/PingClawPortable/Start PingClaw.command"
   ```

5. **First run on target Mac**
   - Double-click `Start PingClaw.command`
   - If blocked: System Settings → Privacy & Security → Open Anyway  
     or right-click → Open

6. **Confirm data location**
   - After setup, check that `/Volumes/PingClaw/PingClawPortable/data/` contains new folders.
   - Host `~/.openclaw` should stay unchanged once portable mode is fully implemented.

## Windows (when portable build available)

1. Copy `PingClawPortable` folder to USB.
2. Place `PingClaw.exe` or portable exe next to `Start PingClaw.bat`.
3. Double-click `Start PingClaw.bat`.

## What to copy vs omit

| Copy to USB | Skip |
|-------------|------|
| `PingClaw.app` / exe | `docs/` (optional) |
| `Start PingClaw.command` / `.bat` | `.git/` |
| `README.txt` | `data/` (empty; created on first run) |
| `.pingclaw-portable` | |
| `VERSION` | |

## Size

Expect **~1 GB** free space for app + growing `data/`.
