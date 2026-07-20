# Sumika Shell — Modules

Modular extensions for [Sumika Shell](https://github.com/iamcheyan/oh-my-desktop),
a Quickshell-based Hyprland desktop environment.

Each directory under this repo is a self-contained module that provides one or
more of: a bar button, a popup section, a settings page, a D-Bus service, and
backend scripts.

## Modules

| Module | ID | Capabilities |
|--------|----|-------------|
| Battery & Power | `battery-power` | Services, popup, settings |
| Brightness & Gamma | `brightness-gamma` | Services |
| Clipboard | `clipboard` | Bar button, CLI scripts |
| Display | `display` | Bar button, popup, settings, scripts |
| File Backup | `file-backup` | Popup, settings, CLI scripts |
| Input Method | `input-method` | Service, popup, schemas |
| Keyboard Remap | `keyboard-remap` | Service, popup, settings, CLI scripts |
| MPRIS Media | `mpris` | Services |
| OCR | `ocr` | Popup, settings, CLI scripts |
| Screenshot | `screenshot` | CLI scripts |
| Session | `session` | Popup |
| System Tray | `systray` | Service |
| Voice Input | `voice` | Service, popup, settings, CLI scripts |
| Windows VM | `windows-vm` | Popup, settings, CLI scripts |

## Module Structure

```
module-id/
├── module.json          # Module manifest (id, name, capabilities)
├── qmldir               # QML module declaration
├── bar/                 # Bar button components
├── bin/                 # CLI scripts (added to PATH)
├── config/              # Config schemas
├── popup/               # Bar popup sections
├── scripts/             # Helper scripts
├── services/            # QML singleton services
└── settings/            # Settings page components
```

## License

MIT
