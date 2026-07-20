# sumika-modules 仓库检查报告

> 日期：2026-07-20
> 仓库：~/development/sumika-modules
> 状态：独立 git 仓库

## 概述

14 个功能模块 + 1 个共享组件模块，共 15 个模块目录。提供 Sumika Shell 的可选功能扩展。

## 模块清单

| 模块 ID | 文件数 | popup | settings | 说明 |
|---|---|---|---|---|
| popup-components | 12 | — | — | 共享 UI 组件（ShellCard 等 10 个） |
| battery-power | 3 | BatteryPopup.qml | — | 电池/电源弹窗 |
| brightness-gamma | 2 | — | — | 亮度/夜间模式（OSD 在核心） |
| clipboard | 2 | — | — | 剪贴板（按钮在核心） |
| display | 4 | DisplayPopup.qml | — | 显示器弹窗 |
| file-backup | 4 | BackupPopupSection.qml | BackupPage.qml | 文件备份 |
| input-method | 4 | InputMethodPopup.qml | — | 输入法弹窗 |
| keyboard-remap | 3 | KeyboardPopup.qml | — | 键盘重映射弹窗 |
| mpris | 2 | — | — | MPRIS 媒体（弹窗在核心） |
| ocr | 4 | OCRPopupSection.qml | OCRPage.qml | OCR 设置 |
| screenshot | 2 | — | — | 截图（bin 在核心） |
| session | 3 | SessionPopup.qml | — | 会话快照弹窗 |
| systray | 2 | — | — | 系统托盘（组件在核心） |
| voice | 4 | VoicePopup.qml | VoicePage.qml | 语音输入设置 |
| windows-vm | 4 | WindowsVmPopup.qml | WindowsVmPage.qml | Windows 虚拟机设置 |

## 文件统计

- 总文件数：56
- QML 文件：25（popup 9 + settings 4 + 共享组件 10 + qmldir 15）
- JSON 文件：15（module.json × 15 + schemas.json × 1）
- 无 bin 脚本（全部在核心）
- 无 service 文件（全部在核心）
- 无重复文件（与核心零重复）

## 每个模块的结构

### popup-components（共享模块）
```
popup-components/
├── module.json          # 无 capabilities（共享模块）
├── qmldir               # module qs.modules.popup-components
├── PopupColumn.qml      # ColumnLayout 包装
├── ToolLauncherRow.qml  # SettingsNavigationRow 包装
├── ShellCard.qml        # 卡片容器（阴影 + 圆角）
├── Divider.qml          # 分割线
├── SectionLabel.qml     # 小标题
├── ActionRow.qml         # 按钮行
├── PopupActionButton.qml # 操作按钮
├── IconActionRow.qml    # 图标按钮行
├── PopupIconButton.qml  # 图标按钮
└── PopupHeader.qml      # 弹窗标题栏
```

### 功能模块标准结构
```
<module-id>/
├── module.json          # 模块清单（id, capabilities, configDefaults）
├── qmldir               # QML 模块声明
├── popup/               # 弹窗 section QML（import qs.modules.popup-components）
│   └── XxxPopup.qml
└── settings/            # 设置页 QML（可选）
    └── XxxPage.qml
```

## module.json 格式

所有 module.json 已统一格式：
- `barButtons`：数组格式（当前全部为空，按钮在核心）
- `popupSections`：`type` 值与核心 `barPopupType` 匹配
- `settingsPages`：`id` 不与核心 primaryPages 冲突
- `configDefaults`：空对象（后续按需填充）

## import 规范

模块 QML 文件统一 import：
```qml
import qs.modules.popup-components  // ShellCard, PopupColumn 等共享组件
import qs.modules.common             // Appearance, TuiStyle, Config
import qs.modules.common.widgets     // NerdIcon, StyledText
import qs.modules.common.functions   // FileUtils, StringUtils
import qs.services                   // Battery, VoiceInput 等核心 singleton
import qs.modules.settings.widgets   // SettingsButton 等设置组件
import QtQuick
import QtQuick.Layouts
import Quickshell
```

**不使用**：
- `import qs.modules.<hyphenated-name>`（连字符模块名在 QML import 语句中非法）
- `import qs.modules.bar`（会导致循环依赖）

## 已清理的内容

| 清理项 | 数量 | 说明 |
|---|---|---|
| 删除重复 service 文件 | 10 | 核心和模块各一份，统一用核心 singleton |
| 删除重复 bin 脚本 | 30 | 核心和模块各一份，统一保留核心 |
| 删除重复 settings 文件 | 10 | 3 个模块的设置页与核心重复 |
| 删除重复 bar 文件 | 2 | clipboard/display 的按钮在核心 |
| 删除重复 scripts 文件 | 10 | display/voice 的辅助脚本在核心 |
| 删除空目录 | 15+ | bin/, services/, scripts/, bar/, settings/ |

## 已知限制

1. **5 个模块无实际功能文件**：brightness-gamma、mpris、systray、clipboard、screenshot 只有 module.json + qmldir。这些模块的功能（OSD 指示器、媒体弹窗、托盘、剪贴板按钮、截图）仍在核心代码中。后续需要将这些功能提取到模块。

2. **模块弹窗未在运行时验证**：9 个 popup QML 文件已修复 import，但未验证它们能否通过 BarStatusPopup 的 Repeater 在运行时成功加载。需要 `omd-restart` 后手动点击测试。

3. **无 bar 按钮注册**：所有模块的 barButtons 为空。bar 按钮在核心 BarContent.qml 中。后续迁移按钮时需要在 module.json 中添加 barButtons 声明。

4. **无 install.sh**：模块没有依赖安装脚本。后续如果模块有自己的 pip/npm 依赖，需要添加。

5. **无 configDefaults**：所有模块的 configDefaults 为空。后续需要根据各模块的配置需求填充。

## Git 历史

```
30276d7 cleanup: remove all remaining dead code from modules
3b67d0d cleanup: remove dead settings files from 3 modules
cddbbe2 cleanup: remove 30 duplicate bin scripts from modules
4b3c42d fix: update qmldir files — remove deleted service references
ae7cc3b refactor: delete 10 duplicated service copies, use core singletons
7a2b73d fix: remove barButtons from clipboard and display module.json
26d4522 fix: add popup-components import to all module popup QML files
1db4388 popup-components: shared UI module for popup components
```