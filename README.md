# Sumika Shell — External Modules

External/third-party modules for [Sumika Shell](https://github.com/iamcheyan/oh-my-desktop).

Default core modules live in the main repo at `OMD/modules/`. This repository contains
optional or platform-specific extensions loaded via `SUMIKA_MODULES_HOME`.

## Modules

| Module | ID | Capabilities |
|--------|----|-------------|
| Brightness & Gamma | `brightness-gamma` | Services |
| Clipboard | `clipboard` | Bar button, CLI scripts |
| File Backup | `file-backup` | Popup, settings, CLI scripts |
| Keyboard Remap | `keyboard-remap` | Service, popup, settings, CLI scripts |
| OCR | `ocr` | Popup, settings, CLI scripts |
| Popup Components | `popup-components` | Shared UI components |
| Screenshot | `screenshot` | CLI scripts |
| Voice Input | `voice` | Service, popup, settings, CLI scripts |
| Windows VM | `windows-vm` | Popup, settings, CLI scripts |

## Architecture

Modules are loaded via double-path resolution:
1. `OMD/modules/` (default core modules, priority)
2. `SUMIKA_MODULES_HOME` (this repo, external overrides — duplicate IDs skipped)

Each directory is a self-contained module with `module.json`, `qmldir`, and
optional QML components (popups, settings pages, bar widgets).

## License

MIT
