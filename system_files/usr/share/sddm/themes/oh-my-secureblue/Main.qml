// oh-my-secureblue login screen: user, password, restart and shut down. No logo,
// no distro name, always starts sway. Colors: Catppuccin Mocha (MIT, (c) 2021 Catppuccin).
import QtQuick 2.15

Rectangle {
    width: 1280
    height: 800
    color: "#1e1e2e"

    property string message: ""

    // sway is the only session this image supports
    function swaySession() {
        for (var i = 0; i < sessionModel.rowCount(); i++) {
            var file = sessionModel.data(sessionModel.index(i, 0), Qt.UserRole + 2)  // FileRole
            if (file === "sway.desktop") return i
        }
        return sessionModel.lastIndex
    }

    Connections {
        target: sddm
        function onLoginFailed() {
            message = "Login failed"
            password.text = ""
            password.forceActiveFocus()
        }
    }

    Column {
        anchors.centerIn: parent
        spacing: 12

        Rectangle {
            width: 320; height: 44; radius: 6
            color: "#313244"
            border.color: user.activeFocus ? "#89b4fa" : "#45475a"

            TextInput {
                id: user
                anchors.fill: parent
                anchors.margins: 14
                verticalAlignment: TextInput.AlignVCenter
                color: "#cdd6f4"
                font.family: "JetBrains Mono"
                font.pixelSize: 16
                clip: true
                focus: true
                KeyNavigation.tab: password
                onAccepted: password.forceActiveFocus()
                onTextChanged: message = ""

                Text {
                    anchors.fill: parent
                    verticalAlignment: Text.AlignVCenter
                    visible: !parent.text
                    text: "user"
                    color: "#6c7086"
                    font: parent.font
                }
            }
        }

        Rectangle {
            width: 320; height: 44; radius: 6
            color: "#313244"
            border.color: password.activeFocus ? "#89b4fa" : "#45475a"

            TextInput {
                id: password
                anchors.fill: parent
                anchors.margins: 14
                verticalAlignment: TextInput.AlignVCenter
                color: "#cdd6f4"
                font.family: "JetBrains Mono"
                font.pixelSize: 16
                font.letterSpacing: 4
                clip: true
                echoMode: TextInput.Password
                KeyNavigation.tab: user
                onAccepted: sddm.login(user.text, password.text, swaySession())
                onTextChanged: message = ""

                Text {
                    anchors.fill: parent
                    verticalAlignment: Text.AlignVCenter
                    visible: !parent.text
                    text: "password"
                    color: "#6c7086"
                    font.family: "JetBrains Mono"
                    font.pixelSize: 16
                }
            }
        }

        Text {
            anchors.horizontalCenter: parent.horizontalCenter
            height: 20
            text: message || (keyboard.capsLock ? "Caps Lock is on" : "")
            color: message ? "#f38ba8" : "#f9e2af"
            font.family: "JetBrains Mono"
            font.pixelSize: 14
        }
    }

    Row {
        anchors.right: parent.right
        anchors.bottom: parent.bottom
        anchors.margins: 24
        spacing: 24

        Text {
            text: "Restart"
            color: "#6c7086"
            font.family: "JetBrains Mono"
            font.pixelSize: 14
            MouseArea { anchors.fill: parent; onClicked: sddm.reboot() }
        }

        Text {
            text: "Shut down"
            color: "#6c7086"
            font.family: "JetBrains Mono"
            font.pixelSize: 14
            MouseArea { anchors.fill: parent; onClicked: sddm.powerOff() }
        }
    }
}
