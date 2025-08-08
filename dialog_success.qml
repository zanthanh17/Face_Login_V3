import QtQuick 2.15
import QtQuick.Layouts 1.15

Item {
    id: successDialog
    anchors.fill: parent
    visible: false

    // Public properties
    property string userName: "Phạm Quang Tài"
    property string userTitle: "Intern"

    // API
    signal closed()

    function show() { successDialog.visible = true; autoClose.restart() }
    function hide() { successDialog.visible = false; closed() }

    // Auto close after 5 seconds
    Timer {
        id: autoClose
        interval: 5000
        repeat: false
        running: false
        onTriggered: successDialog.hide()
    }

    // Opaque white backdrop to completely cover underlying frame
    Rectangle {
        anchors.fill: parent
        color: "#ffffff"
        opacity: 1.0
        MouseArea { anchors.fill: parent; onClicked: successDialog.hide() }
    }

    // White card background - sized to fit content
    Rectangle {
        id: dialogCard
        width: Math.min(parent.width * 0.85, 320)
        height: content.implicitHeight + 32
        color: "#ffffff"
        radius: 16
        border.color: "#e0e0e0"
        border.width: 1
        anchors.centerIn: parent

        // Content container
        Column {
            id: content
            anchors.centerIn: parent
            spacing: 20

            // Check icon
            Rectangle {
                width: 48; height: 48; radius: 24
                color: "#eaf8ef"
                border.color: "#27ae60"
                border.width: 1
                anchors.horizontalCenter: parent.horizontalCenter
                Image { source: "qrc:/assets/icons/success-check.png"; anchors.centerIn: parent; sourceSize.width: 26; sourceSize.height: 26; fillMode: Image.PreserveAspectFit }
            }

            // Title
            Text {
                text: "Successful"
                font.pixelSize: 20
                font.bold: true
                color: "#1a1a1a"
                anchors.horizontalCenter: parent.horizontalCenter
            }

            // Avatar + info row
            Row {
                spacing: 16
                anchors.horizontalCenter: parent.horizontalCenter
                
                // Avatar circle
                Rectangle {
                    id: avatar
                    width: 100; height: 100; radius: 50
                    color: "#ffffff"
                    border.color: "#2ecc71"
                    border.width: 3
                    Image { anchors.centerIn: parent; source: "qrc:/assets/images/user.png"; width: parent.width * 0.95; height: width; fillMode: Image.PreserveAspectFit; opacity: 0.95 }
                }
                
                // Info texts
                Column {
                    spacing: 6
                    anchors.verticalCenter: avatar.verticalCenter
                    Text { text: successDialog.userTitle; color: "#9b9b9b"; font.pixelSize: 14 }
                    Text { text: successDialog.userName; color: "#1a1a1a"; font.pixelSize: 18; font.bold: true }
                }
            }

            // Greeting card
            Rectangle {
                width: Math.min(parent.width, 280)
                height: 80
                radius: 14
                color: "#f6fffa"
                border.color: "#2ecc71"
                border.width: 2
                anchors.horizontalCenter: parent.horizontalCenter
                Column {
                    anchors.fill: parent
                    anchors.margins: 12
                    spacing: 4
                    Text { text: "Hi, " + successDialog.userName; font.pixelSize: 16; color: "#1a1a1a" }
                    Text { text: "Hope your day is going smoothly"; font.pixelSize: 16; color: "#1a1a1a"; wrapMode: Text.WordWrap }
                }
            }
        }
    }
}
