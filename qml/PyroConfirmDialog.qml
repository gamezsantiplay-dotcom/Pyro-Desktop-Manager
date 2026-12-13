import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

Dialog {
    id: dialog
    required property var paletteRoot
    property string message: ""
    parent: Overlay.overlay
    anchors.centerIn: parent
    width: Math.min(460, parent.width - 32)
    modal: true
    padding: 20
    closePolicy: Popup.CloseOnEscape
    background: Rectangle {
        color: dialog.paletteRoot.surface
        border.color: dialog.paletteRoot.accent
        border.width: 2
    }
    header: Label {
        padding: 20
        text: dialog.title.toUpperCase()
        color: dialog.paletteRoot.fg
        font.bold: true
        wrapMode: Text.WordWrap
    }
    contentItem: Label {
        text: dialog.message
        color: dialog.paletteRoot.fg
        wrapMode: Text.WordWrap
    }
    footer: RowLayout {
        spacing: 12
        Item { Layout.fillWidth: true }
        Button { text: "CANCEL"; onClicked: dialog.reject() }
        Button { text: "CONFIRM"; onClicked: dialog.accept()
            background: Rectangle { color: dialog.paletteRoot.accent }
            contentItem: Label { text: "CONFIRM"; color: dialog.paletteRoot.fg; horizontalAlignment: Text.AlignHCenter; verticalAlignment: Text.AlignVCenter }
        }
    }
}
