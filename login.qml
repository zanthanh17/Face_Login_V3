import QtQuick 2.15
import QtQuick.Layouts 1.15

/*
  Login page mock for debugging without camera. Clicking inside the scan frame
  will display a success dialog overlay.
*/

Item {
    id: loginPage
    anchors.fill: parent
    signal openSettingsRequested()

    /* public API */
    property string userName: "Phạm Quang Tài"
    property string userTitle: "Intern"

    /* palette */
    readonly property color cardBackground: "#ffffff"
    readonly property color mutedText: "#666666"
    readonly property color frameGray: "#cfd3d6"

    /* root card */
    Rectangle {
        id: card
        width: Math.min(parent.width, 720)
        height: Math.min(parent.height, 1280)
        color: cardBackground
        radius: 6
        border.color: "#d9d9d9"
        anchors.centerIn: parent
        anchors.margins: 24

        // Header
        Item {
            id: header
            anchors {
                left: parent.left
                right: parent.right
                top: parent.top
                leftMargin: 16
                rightMargin: 16
                topMargin: 12
            }
            height: 50

            // Logo on the left
            Image {
                id: logo
                source: "qrc:/assets/icons/logo.png"
                anchors.left: parent.left
                anchors.verticalCenter: parent.verticalCenter
                sourceSize.width: 50
                sourceSize.height: 50
                fillMode: Image.PreserveAspectFit
            }

            // Time centered to the card, independent of left/right widths
            Text {
                id: timeLabel
                text: Qt.formatTime(new Date(), "h:mm AP")
                color: "#1a1a1a"
                font.pixelSize: 24
                anchors.horizontalCenter: parent.horizontalCenter
                anchors.verticalCenter: parent.verticalCenter
            }
            Timer {
                interval: 1000; running: true; repeat: true
                onTriggered: timeLabel.text = Qt.formatTime(new Date(), "h:mm AP")
            }

            // Gear on the right
            Image {
                id: settingsIcon
                source: "qrc:/assets/icons/setting.png"
                anchors.right: parent.right
                anchors.verticalCenter: parent.verticalCenter
                sourceSize.width: 50
                sourceSize.height: 50
                fillMode: Image.PreserveAspectFit
                MouseArea {
                    anchors.fill: parent
                    hoverEnabled: true
                    cursorShape: Qt.PointingHandCursor
                    onClicked: loginPage.openSettingsRequested()
                }
            }
        }

        // Scan area + frame (click to show success dialog)
        Item {
            id: scanContainer
            anchors {
                left: parent.left
                right: parent.right
                top: header.bottom
                bottom: footer.top
                leftMargin: 16
                rightMargin: 16
                topMargin: 12
                bottomMargin: 12
            }

            // Gray portrait background like the mock
            Rectangle {
                id: scanArea
                anchors.centerIn: parent
                width: parent.width
                height: parent.height - 16
                radius: 12
                color: "#cfd6dc"
            }

            // Silhouette image centered, slightly inset
            Image {
                id: silhouette
                anchors.centerIn: scanArea
                source: "qrc:/assets/images/user_bg.png"
                width: scanArea.width * 0.86
                height: scanArea.height * 0.86
                fillMode: Image.PreserveAspectFit
                opacity: 0.9
            }

            // Dark rounded corner frame overlay (on top)
            Image {
                id: faceFrame
                anchors.centerIn: scanArea
                source: "qrc:/assets/icons/face-frame.png"
                width: Math.min(scanArea.width * 0.72, scanArea.height * 0.72)
                height: width
                fillMode: Image.PreserveAspectFit
                opacity: 1.0
            }

            // Click anywhere in the frame area to show success dialog
            MouseArea {
                id: successMouseArea
                anchors.fill: faceFrame
                onClicked: {
                    if (successLoader.item) {
                        successLoader.item.userName = loginPage.userName
                        successLoader.item.userTitle = loginPage.userTitle
                        successLoader.item.show()
                    }
                }
            }
        }

        // Footer hint (small)
        Text {
            id: footer
            anchors {
                left: parent.left
                right: parent.right
                bottom: parent.bottom
                leftMargin: 16
                rightMargin: 16
                bottomMargin: 12
            }
            color: mutedText
            text: "Tap inside frame for success, outside for failed"
            font.pixelSize: 12
            elide: Text.ElideRight
        }

        // Success dialog overlay
        Loader {
            id: successLoader
            anchors.fill: parent
            source: "qrc:/dialog_success.qml"
            active: true
            onLoaded: {
                if (item) {
                    item.visible = false
                }
            }
        }

        // Failed dialog overlay
        Loader {
            id: failedLoader
            anchors.fill: parent
            source: "qrc:/dialog_failed.qml"
            active: true
            onLoaded: {
                if (item) {
                    item.visible = false
                }
            }
        }

        // Click outside frame area to show failed dialog
        MouseArea {
            anchors.fill: scanContainer
            enabled: true
            onPressed: {
                // Check if the press is outside the face frame
                var framePos = faceFrame.mapFromItem(scanContainer, mouseX, mouseY)
                if (framePos.x < 0 || framePos.x > faceFrame.width || 
                    framePos.y < 0 || framePos.y > faceFrame.height) {
                    if (failedLoader.item) {
                        failedLoader.item.show()
                    }
                }
            }
        }
    }
}
