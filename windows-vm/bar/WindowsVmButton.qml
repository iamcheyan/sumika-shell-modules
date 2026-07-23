import qs
import qs.modules.common
import qs.modules.common.widgets
import QtQuick

BarModuleButton {
    icon: NerdIconMap.desktop
    active: GlobalStates.barPopupType === "windows-vm"
    onClicked: {
        if (Date.now() - GlobalStates.barPopupDismissedAt < 200) return;
        GlobalStates.barPopupType = GlobalStates.barPopupType === "windows-vm" ? "" : "windows-vm";
    }
}
