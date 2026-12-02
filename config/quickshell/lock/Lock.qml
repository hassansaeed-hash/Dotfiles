import QtQuick
import Quickshell
import Quickshell.Io
import Quickshell.Wayland
import Quickshell.Services.Pam
import qs

// Minimal lockscreen: big clock, date, and a row of dots while you type.
// Uses ext-session-lock (WlSessionLock) + PAM.
Scope {
    id: root

    property string pw: ""            // what has been typed (shared by every monitor)
    property bool busy: false         // PAM is checking the password
    property string status: ""        // error text under the dots

    SystemClock {
        id: clock
        precision: SystemClock.Minutes
    }

    // qs ipc call lock lock
    IpcHandler {
        target: "lock"
        function lock(): void { sessionLock.locked = true; }
    }

    // ───────────── PAM ─────────────
    function submit() {
        if (busy || pw === "") return;
        busy = true;
        status = "";
        pam.start();          // pam then asks for the password, see onResponseRequiredChanged
    }

    PamContext {
        id: pam
        config: "password"
        configDirectory: Quickshell.shellPath("lock/pam.d")

        onResponseRequiredChanged: {
            if (!responseRequired) return;
            respond(root.pw);
        }

        onCompleted: result => {
            root.busy = false;
            root.pw = "";
            if (result === PamResult.Success) {
                root.status = "";
                sessionLock.locked = false;
            } else if (result === PamResult.MaxTries) {
                root.status = "Too many attempts";
            } else if (result === PamResult.Failed) {
                root.status = "Wrong password";
            } else {
                root.status = "Authentication error";
            }
        }
    }

    // ───────────── The lock ─────────────
    WlSessionLock {
        id: sessionLock

        onLockedChanged: {
            if (locked) {
                root.pw = "";
                root.status = "";
                root.busy = false;
            } else {
                pam.abort();
            }
        }

        // one surface is created per monitor
        WlSessionLockSurface {
            color: Theme.surface

            FocusScope {
                anchors.fill: parent
                focus: true

                Keys.onPressed: event => {
                    if (root.busy) { event.accepted = true; return; }

                    if (event.key === Qt.Key_Return || event.key === Qt.Key_Enter) {
                        root.submit();
                    } else if (event.key === Qt.Key_Backspace) {
                        root.pw = root.pw.slice(0, -1);
                        root.status = "";
                    } else if (event.key === Qt.Key_Escape
                               || ((event.modifiers & Qt.ControlModifier) && event.key === Qt.Key_U)) {
                        root.pw = "";
                        root.status = "";
                    } else if (event.text.length === 1
                               && event.text.charCodeAt(0) >= 32 && event.text.charCodeAt(0) < 127) {
                        root.pw += event.text;
                        root.status = "";
                    } else {
                        return;
                    }
                    event.accepted = true;
                }

                Column {
                    anchors.centerIn: parent
                    spacing: 6

                    Text {
                        anchors.horizontalCenter: parent.horizontalCenter
                        text: Qt.formatDateTime(clock.date, "hh:mm AP")
                        color: Theme.text
                        font.family: Theme.fontName
                        font.pixelSize: Theme.fontSize + 55
                        font.bold: true
                    }

                    Text {
                        anchors.horizontalCenter: parent.horizontalCenter
                        text: Qt.formatDateTime(clock.date, "dddd, d MMMM")
                        color: Theme.muted
                        font.family: Theme.fontName
                        font.pixelSize: Theme.fontSize + 1
                    }

                    Item { width: 1; height: 44 }     // spacer

                    // password dots (or a hint when empty)
                    Item {
                        anchors.horizontalCenter: parent.horizontalCenter
                        width: 320
                        height: 16

                        Text {
                            anchors.centerIn: parent
                            visible: root.pw.length === 0
                            text: root.busy ? "Checking..." : Quickshell.env("USER")
                            color: Theme.muted
                            font.family: Theme.fontName
                            font.pixelSize: Theme.fontSize - 1
                        }

                        Row {
                            anchors.centerIn: parent
                            spacing: 8
                            opacity: root.busy ? 0.5 : 1

                            Repeater {
                                model: Math.min(root.pw.length, 22)
                                delegate: Rectangle {
                                    width: 10
                                    height: 10
                                    radius: 5
                                    color: Theme.accent
                                }
                            }
                        }
                    }

                    // error line
                    Text {
                        anchors.horizontalCenter: parent.horizontalCenter
                        height: 28
                        verticalAlignment: Text.AlignBottom
                        text: root.status
                        color: Theme.red
                        font.family: Theme.fontName
                        font.pixelSize: Theme.fontSize - 2
                        font.bold: true
                    }
                }
            }
        }
    }
}
