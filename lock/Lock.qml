pragma ComponentBehavior: Bound
import qs.services
import QtQuick
import Quickshell

LockScreen {
    id: root

    lockSurface: LockSurface {
        context: root.context
    }

    Component.onCompleted: LockService.register(() => root.lock())
    Component.onDestruction: LockService.register(null)
}
