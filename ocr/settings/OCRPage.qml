import qs
import qs.modules.common
import qs.modules.common.widgets
import qs.modules.common.functions
import qs.modules.settings
import qs.modules.settings.widgets
import QtQuick
import QtQuick.Layouts
import Quickshell

PageBody {
    id: pageRoot
    property var settingsRoot: null

    SettingsCard {
        title: "OCR Recognition"
        subtitle: "PaddleOCR engine, model and test"

        ButtonRow {
            SettingsButton {
                label: "Open OCR Settings"
                iconName: "text_snippet"
                onClicked: {
                    if (settingsRoot) settingsRoot.dismiss();
                    Quickshell.execDetached([`${FileUtils.trimFileProtocol(Directories.config)}/omd/bin/omd-launch-settings-ocr-tui`]);
                }
            }
        }
    }
}
