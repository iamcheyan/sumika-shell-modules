import qs
import qs.modules.common
import qs.modules.common.widgets
import QtQuick

BarModuleButton {
    icon: NerdIconMap.crop
    active: GlobalStates.barPopupType === "ocr"
    onClicked: {
        if (Date.now() - GlobalStates.barPopupDismissedAt < 200) return;
        GlobalStates.barPopupType = GlobalStates.barPopupType === "ocr" ? "" : "ocr";
    }
}
