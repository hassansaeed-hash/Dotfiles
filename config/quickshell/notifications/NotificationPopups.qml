import QtQuick
import Quickshell
import Quickshell.Wayland
import Quickshell.Hyprland
import Quickshell.Services.Notifications
import qs

Variants {
    model: Quickshell.screens

    PanelWindow {
        id: win
        required property var modelData
        screen: modelData

        visible: Hyprland.focusedMonitor?.name === modelData.name
                 && Notifs.popups.length > 0
                 && !Notifs.dnd
                 && !Notifs.centerOpen

        anchors { top: true; right: true }
        margins { top: 12; right: 12 }
        implicitWidth: 340
        implicitHeight: stack.implicitHeight
        color: "transparent"
        exclusionMode: ExclusionMode.Ignore
        WlrLayershell.layer: WlrLayer.Overlay
        WlrLayershell.namespace: "qs-notification-popups"

        Column {
            id: stack
            width: parent.width
            spacing: 8

            Repeater {
                model: Notifs.popups

                delegate: NotificationItem {
                    id: toast
                    required property var modelData
                    notif: modelData
                    card: true
                    width: stack.width

                    // Auto-hide. Critical notifications stay until clicked.
                    // Hovering a toast pauses its timer.
                    Timer {
                        interval: toast.notif.expireTimeout > 0 ? toast.notif.expireTimeout * 1 : 200
                        running: toast.notif.urgency !== NotificationUrgency.Critical && !hover.hovered
                        onTriggered: Notifs.hidePopup(toast.notif)
                    }
                    HoverHandler { id: hover }
                }
            }
        }
    }
}
