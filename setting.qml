import QtQuick 2.15
import QtQuick.Layouts 1.15

Item {
    id: settingsPage
    anchors.fill: parent
    
    // White background
    Rectangle {
        anchors.fill: parent
        color: "#ffffff"
    }

    signal backRequested()
    signal passwordAuthenticated() // New signal for successful authentication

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
            source: "qrc:/assets/icons/wifi.png"
            anchors.right: parent.right
            anchors.verticalCenter: parent.verticalCenter
            sourceSize.width: 50
            sourceSize.height: 50
            fillMode: Image.PreserveAspectFit
            MouseArea {
                anchors.fill: parent
                hoverEnabled: true
                cursorShape: Qt.PointingHandCursor
                onClicked: {/* intentionally left empty */}
            }
        }
    }

    // Header
    RowLayout {
        id: header1
        anchors { left: parent.left; right: parent.right; top: header.bottom; leftMargin: 16; rightMargin: 16; topMargin: 12 }
        spacing: 8

        // Back button
        Rectangle {
            width: 36; height: 36; radius: 8
            color: "#eeeeee"
            border.color: "#c8c8c8"
            Image { 
                source: "qrc:/assets/icons/btn_back.png"
                anchors.centerIn: parent
                sourceSize.width: 50
                sourceSize.height: 50
                fillMode: Image.PreserveAspectFit
            }
            signal backRequested()
            MouseArea { anchors.fill: parent; onClicked: settingsPage.back() }
        }

        Item { Layout.fillWidth: true }
        Text { text: "Setting"; anchors.verticalCenter: parent.verticalCenter; font.pixelSize: 24; font.bold: true }
        Item { Layout.fillWidth: true }
    }

    // Authentication button - just the image
    Image {
        id: authButton
        anchors { left: parent.left; right: parent.right; top: header1.bottom; leftMargin: 16; rightMargin: 16; topMargin: 24 }
        source: "qrc:/assets/icons/btn_auth.png"
        fillMode: Image.PreserveAspectFit
        
        // Make it clickable
        signal authenticationClicked()
        MouseArea {
            anchors.fill: parent
            hoverEnabled: true
            cursorShape: Qt.PointingHandCursor
            onClicked: {
                authButton.authenticationClicked()
                passwordDialogLoader.active = true
            }
        }
    }

    // Password Dialog
    Loader {
        id: passwordDialogLoader
        anchors.fill: parent
        source: "qrc:/dialog_password_auth.qml"
        active: false
        
        onLoaded: {
            if (item) {
                item.cancelClicked.connect(function() {
                    item.hide()
                    passwordDialogLoader.active = false
                })
                item.doneClicked.connect(function() {
                    var enteredPassword = item.password
                    if (enteredPassword === "123456") {
                        console.log("Password correct!")
                        item.hide()
                        passwordDialogLoader.active = false
                        settingsPage.passwordAuthenticated() // Emit signal for successful authentication
                    } else {
                        console.log("Incorrect password!")
                        // Show error message
                        errorMessage.visible = true
                        errorTimer.start()
                    }
                })
            }
        }
    }

    // Error message
    Rectangle {
        id: errorMessage
        anchors.centerIn: parent
        width: 300
        height: 60
        radius: 8
        color: "#e74c3c"
        border.color: "#c0392b"
        border.width: 1
        visible: false
        
        Text {
            anchors.centerIn: parent
            text: "Incorrect password"
            color: "#ffffff"
            font.pixelSize: 16
            font.bold: true
        }
        
        Timer {
            id: errorTimer
            interval: 2000
            onTriggered: errorMessage.visible = false
        }
    }

    // API for navigation
    function back() {
        if (settingsPage.parent && settingsPage.parent.StackView) {
            // no-op, main handles stack; keep function for external hookup if needed
        }
        settingsPage.backRequested()
    }
}
