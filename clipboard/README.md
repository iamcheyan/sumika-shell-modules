# Clipboard Module

基于 cliphist 的剪贴板历史应用。

## Module Identity

- **ID**: `clipboard`
- **Kind**: `shared` (not `application` — on-demand QS process managed by the shell script)
- **Schema**: v2
- **Binary path**: `bin/omd-clipboard`

## Ownership

| Artifact | Owner | Notes |
|---|---|---|
| `bin/omd-clipboard` | Clipboard module | Shell script managing lifecycle and IPC |
| `bin/omd-clipboard-store` | Clipboard module | `wl-paste` watcher for persistent history |
| `bin/omd-kitty-smart-paste` | Clipboard module | Kitty terminal paste optimization |
| QML widgets (`bar/`, `apps/omd-clipboard/`) | Clipboard module | All UI lives in sumika-modules |
| `clipboard.toggle`/`open`/`close`/`paste` actions | ActionManager | Registered by `_registerClipboardActions()` in ActionManager.qml |
| Bar button | ModuleLoader | Widget registered via `module.json` → registry |

### Path Resolution

The clipboard binary path is resolved dynamically from the registry at runtime:

```
ActionManager._modulePath("clipboard")  → /home/.../sumika-modules/clipboard
                                            + bin/omd-clipboard
```

`_modulePath()` reads `ModuleLoader._registry` (populated from staging-dir `module.json`)
and returns the module's `path` field. The binary is appended by convention: `path/bin/omd-clipboard`.

## Lifecycle

Unlike `kind: "application"` modules (managed by ApplicationManager + ProcessSupervisor),
the clipboard is `kind: "shared"` and uses `type: "process"` actions via `Quickshell.execDetached()`.

### Start / Toggle

```
clipboard.toggle (ActionManager._doInvoke - type: "process")
  → execDetached("bin/omd-clipboard", ["toggle"])
    → omd-clipboard checks is_running via pgrep
      → NOT running: exec qs -p apps/omd-clipboard (exports OMD_CLIPBOARD_ON_DEMAND=1)
      → ALREADY running: qs -p app_dir ipc call clipboard toggle
```

The QS process exits when the clipboard window closes (`OMD_CLIPBOARD_ON_DEMAND=1`).

### Close

```
clipboard.close (ActionManager._doInvoke - type: "process")
  → execDetached("bin/omd-clipboard", ["close"])
    → omd-clipboard sends IPC "close" to running clipboard QS
    → QS window closes → process exits
```

### Paste

```
clipboard.paste (ActionManager._doInvoke - type: "process")
  → execDetached("bin/omd-clipboard", ["paste"])
    → omd-clipboard sends IPC "paste" to running clipboard QS
```

### Crash Recovery

```
kill -9 <clipboard QS PID>  → process dead
next clipboard.toggle        → omd-clipboard finds no running instance
                             → exec qs (fresh launch)
```

No ProcessSupervisor involvement — the shell script is its own lifecycle manager.

## Why `type: "process"` Not `type: "supervised"`

ProcessSupervisor's singleton semantics (`start()` is no-op when already running) are
wrong for clipboard because `toggle`, `close`, and `paste` need to send IPC to the
running instance. With `type: "supervised"`:

- `ps.start()` returns the existing PID (no new process) → no IPC sent
- Actions that only need to send IPC (`close`, `paste`) can't skip `start()`

The shell script already handles the "start if not running, send IPC if running"
pattern correctly. Using `execDetached()` bypasses ProcessSupervisor entirely — the
shell script IS the lifecycle manager.

## Test Checklist

- [x] `toggle` loads clipboard process (PID appears)
- [x] `toggle` sends IPC to running instance (no duplicate process)
- [x] `close` sends IPC close to running instance (process exits)
- [x] `paste` sends IPC paste to running instance
- [x] `kill -9 <PID>` then `toggle` re-launches clipboard
- [x] All operations produce no ProcessSupervisor errors in bar log
