# Architecture

## Goal

Run PingClaw entirely from a USB drive. All mutable state stays under `PingClawPortable/data/` on the drive. The host machine must not receive `~/.openclaw`, `~/.pingclaw`, or `~/Library/Application Support/PingClaw`.

## Data layout

| Path on USB | Replaces (today) | Contents |
|-------------|------------------|----------|
| `data/pingclaw/` | Electron `userData`, `~/.pingclaw` | Settings store, logs, device identity, updater cache |
| `data/openclaw/` | `~/.openclaw` | `openclaw.json`, agents, skills, workspaces, sessions, extensions, media |

## Detection (planned in PingClaw)

Portable mode activates when any of:

1. `.pingclaw-portable` exists next to the executable
2. `resources/portable.marker` inside a portable build
3. `PINGCLAW_PORTABLE=1` (launcher sets this)

Bootstrap (before `app.ready`):

```ts
app.setPath('userData', '<root>/data/pingclaw')
process.env.OPENCLAW_STATE_DIR = '<root>/data/openclaw'
process.env.OPENCLAW_CONFIG_PATH = '<root>/data/openclaw/openclaw.json'
```

Gateway child process must inherit the same env — no fallback to `HOME/.openclaw`.

## This repo vs PingClaw

| Repo | Role |
|------|------|
| **PingClawPortable** (this) | USB folder template, launchers, user docs |
| **PingClaw** | App binary, `PortableRuntime`, portable CI target |

## Phases

### Phase 0 — Template (this repo) ✅

- Directory layout, launchers, markers, documentation

### Phase 1 — Path layer in PingClaw

- `electron/utils/portable-runtime.ts`
- Replace all `homedir()/.openclaw` with centralized getters
- Gateway `forkEnv` injection

### Phase 2 — UX & disabled features

- Hide login-at-startup, CLI install to `~/.local/bin`
- Settings shows "Portable mode · data on USB"

### Phase 3 — CI portable artifacts

- `PingClawPortable-*-mac-{arch}.zip`
- `PingClawPortable-*-win-x64.exe` (portable target)

### Phase 4 — Optional import wizard ✅

- One-time migration from host `~/.openclaw` → USB `data/openclaw`
- Offered on first portable setup when host data exists; also available in Settings

## Interim launcher behavior

Current launchers set:

- `PINGCLAW_PORTABLE=1`
- `PINGCLAW_PORTABLE_ROOT=<folder>`
- `CLAWX_USER_DATA_DIR=<root>/data/pingclaw`
- `OPENCLAW_STATE_DIR=<root>/data/openclaw`
- `OPENCLAW_CONFIG_PATH=<root>/data/openclaw/openclaw.json`

macOS also sets `HOME=<root>/data/home` as a safety net until PingClaw fully respects env vars.

## Risks

- Missed code path still writing to host → CI "no host pollution" test
- Slow USB 2.0 → document USB 3.0 recommendation
- Unsigned macOS builds → right-click Open (same as alpha releases)
