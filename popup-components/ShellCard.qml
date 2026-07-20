import qs.modules.common
import qs.modules.common.widgets
import QtQuick
import QtQuick.Layouts

Item {
    id: card
    default property alias content: cardColumn.data
    property int padding: 14
    property int gap: Appearance.sizes.elevationMargin
    property int gapTop: gap
    property int gapBottom: gap

    Layout.fillWidth: true
    implicitWidth: parent?.width ?? 0
    implicitHeight: visible ? (cardBg.implicitHeight + gapTop + gapBottom) : 0
    height: implicitHeight
    visible: true

    StyledRectangularShadow {
        target: cardBg
        visible: card.visible
    }

    Rectangle {
        id: cardBg
        anchors {
            left: parent.left
            right: parent.right
            top: parent.top
            leftMargin: card.gap
            rightMargin: card.gap
            topMargin: card.gapTop
            bottomMargin: card.gapBottom
        }
        color: TuiStyle.bg
        radius: TuiStyle.shellRadius
        border.width: TuiStyle.borderWidth
        border.color: TuiStyle.menuBorder
        clip: true
        implicitHeight: cardColumn.implicitHeight + card.padding * 2
        height: implicitHeight

        ColumnLayout {
            id: cardColumn
            anchors {
                left: parent.left
                right: parent.right
                top: parent.top
                margins: card.padding
            }
            spacing: 0
        }
    }
}