import qs.modules.common.functions
import QtQuick
import QtQuick.Layouts
import Quickshell
import qs.modules.popup-components
import qs.modules.common.widgets

PopupColumn {
    PopupHeader {
        Layout.fillWidth: true
        icon: NerdIconMap.text_snippet
        title: "OCR Recognition"
        subtitle: "PaddleOCR engine, model and test"
    }

    ToolLauncherRow {
        icon: "text_snippet"
        title: "OCR Settings"
        subtitle: "Configure PaddleOCR engine and models"
        onClicked: {
            Quickshell.execDetached([`${FileUtils.trimFileProtocol(Directories.config)}/omd/bin/omd-launch-settings-ocr-tui`]);
        }
    }
}
