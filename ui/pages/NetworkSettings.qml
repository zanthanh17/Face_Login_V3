// ui/pages/NetworkSettings.qml
import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import "../components"

Item {
    id: networkPage
    signal backRequested()
    signal wifiConfigured(bool success)

    property bool wifiEnabled: true
    property bool isConnecting: false
    property string currentSSID: ""
    property int signalStrength: 0
    property bool isConnected: false
    property bool keyboardOpened: false
    property string connectionStatus: "" // "success", "incorrect", "not_wifi", "fail", ""

    // Real WiFi networks data from backend
    property var availableNetworks: []

    HeaderBar {
        id: header
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.top: parent.top
        wifiConnected: isConnected
    }

    RowLayout {
        id: titleRow
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.top: header.bottom
        anchors.margins: 12
        spacing: 8
        height: 48

        ToolButton {
            Layout.preferredWidth: 40
            Layout.preferredHeight: 40
            background: Rectangle { radius: width/2; color: "#ECEFF4"; border.color: "#D2D7DE" }
            contentItem: Label {
                text: "\u2039"
                font.pixelSize: 22
                horizontalAlignment: Text.AlignHCenter
                verticalAlignment: Text.AlignVCenter
                color: "#333"
            }
            onClicked: networkPage.backRequested()
        }

        Label {
            text: "Wi-fi"
            font.pixelSize: 20
            font.bold: true
            color: "#333"
            Layout.alignment: Qt.AlignVCenter
        }
    }

    ScrollView {
        id: scrollView
        anchors.top: titleRow.bottom
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.bottom: parent.bottom
        anchors.margins: 16
        clip: true

        ColumnLayout {
            width: scrollView.width - 32
            spacing: 16

            // WiFi Enable/Disable Toggle
            Rectangle {
                Layout.fillWidth: true
                height: 60
                radius: 12
                color: "#FFFFFF"
                border.color: "#E0E0E0"
                border.width: 1

                RowLayout {
                    anchors.fill: parent
                    anchors.margins: 16
                    spacing: 12

                    Label {
                        text: "Wi-fi"
                        font.pixelSize: 16
                        font.bold: true
                        color: "#333"
                        Layout.fillWidth: true
                    }

                    Switch {
                        id: wifiSwitch
                        checked: wifiEnabled
                        onCheckedChanged: {
                            wifiEnabled = checked
                            if (!checked) {
                                isConnected = false
                                currentSSID = ""
                                connectionStatus = ""
                                networkPage.wifiConfigured(false)
                            }
                        }
                    }
                }
            }

            // Connected Network Status (when connected)
            Rectangle {
                visible: wifiEnabled && isConnected && connectionStatus === "success"
                Layout.fillWidth: true
                height: 60
                radius: 12
                color: "#E3F2FD"
                border.color: "#2196F3"
                border.width: 2

                RowLayout {
                    anchors.fill: parent
                    anchors.margins: 16
                    spacing: 12

                    Image {
                        source: "qrc:/assets/icons/wifi.png"
                        Layout.preferredWidth: 24
                        Layout.preferredHeight: 24
                        fillMode: Image.PreserveAspectFit
                    }

                    ColumnLayout {
                        Layout.fillWidth: true
                        spacing: 2

                        Label {
                            text: currentSSID
                            font.pixelSize: 16
                            font.bold: true
                            color: "#1976D2"
                        }

                        Label {
                            text: "Connected"
                            font.pixelSize: 12
                            color: "#1976D2"
                        }
                    }

                    Image {
                        source: "qrc:/assets/icons/success-check.png"
                        Layout.preferredWidth: 20
                        Layout.preferredHeight: 20
                        fillMode: Image.PreserveAspectFit
                    }
                }
            }

            // WiFi List Label
            Label {
                visible: wifiEnabled
                text: "Wi-fi list"
                font.pixelSize: 16
                font.bold: true
                color: "#333"
                Layout.topMargin: 8
            }

            // WiFi Networks List
            Repeater {
                model: wifiEnabled ? availableNetworks : []
                delegate: Rectangle {
                    Layout.fillWidth: true
                    height: 50
                    radius: 8
                    color: "#FFFFFF"
                    border.color: "#E0E0E0"
                    border.width: 1

                    RowLayout {
                        anchors.fill: parent
                        anchors.margins: 12
                        spacing: 12

                        // WiFi signal icon
                        Image {
                            source: "qrc:/assets/icons/wifi.png"
                            Layout.preferredWidth: 20
                            Layout.preferredHeight: 20
                            fillMode: Image.PreserveAspectFit
                            opacity: modelData.strength / 3.0
                        }

                        // Network name
                        Label {
                            text: modelData.ssid
                            font.pixelSize: 14
                            color: "#333"
                            Layout.fillWidth: true
                        }

                        // Security icon
                        Image {
                            visible: modelData.secured
                            source: "qrc:/assets/icons/portrait-circle.png"
                            Layout.preferredWidth: 16
                            Layout.preferredHeight: 16
                            fillMode: Image.PreserveAspectFit
                        }

                        // Arrow
                        Label {
                            text: "\u203A"
                            font.pixelSize: 16
                            color: "#666"
                        }
                    }

                    MouseArea {
                        anchors.fill: parent
                        enabled: !isConnecting && wifiEnabled
                        onClicked: connectToNetwork(modelData)
                    }
                }
            }

            // WiFi Disabled State
            Rectangle {
                visible: !wifiEnabled
                Layout.fillWidth: true
                height: 120
                radius: 12
                color: "#F5F5F5"
                border.color: "#E0E0E0"
                border.width: 1

                ColumnLayout {
                    anchors.centerIn: parent
                    spacing: 12

                    Image {
                        source: "qrc:/assets/icons/disconnectwifi.png"
                        Layout.alignment: Qt.AlignHCenter
                        Layout.preferredWidth: 48
                        Layout.preferredHeight: 48
                        fillMode: Image.PreserveAspectFit
                        opacity: 0.5
                    }

                    Label {
                        text: "Device is Offline. Please turn on WiFi to\nuse network connection."
                        font.pixelSize: 14
                        color: "#666"
                        horizontalAlignment: Text.AlignHCenter
                        Layout.alignment: Qt.AlignHCenter
                    }
                }
            }

            Item { Layout.preferredHeight: 20 } // Bottom spacing
        }
    }

    // Password Dialog
    Dialog {
        id: passwordDialog
        modal: true
        focus: true
        x: (networkPage.width - width) / 2
        y: (networkPage.height - height) / 2
        width: Math.min(networkPage.width - 40, 320)
        height: 200
        title: ""

        property string targetSSID: ""

        background: Rectangle {
            radius: 12
            color: "#FFFFFF"
            border.color: "#E0E0E0"
            border.width: 1
        }

        onClosed: {
            networkPage.keyboardOpened = false
            passwordField.focus = false
            passwordField.text = ""
        }

        ColumnLayout {
            anchors.fill: parent
            anchors.margins: 20
            spacing: 16

            Label {
                text: passwordDialog.targetSSID
                font.pixelSize: 16
                font.bold: true
                color: "#333"
                Layout.fillWidth: true
                horizontalAlignment: Text.AlignHCenter
            }

            Rectangle {
                Layout.fillWidth: true
                height: 40
                radius: 6
                color: "#FFFFFF"
                border.color: "#E0E0E0"
                border.width: 1

                RowLayout {
                    anchors.fill: parent
                    anchors.margins: 8
                    spacing: 8

                    TextField {
                        id: passwordField
                        Layout.fillWidth: true
                        placeholderText: "Password"
                        echoMode: showPassword ? TextInput.Normal : TextInput.Password
                        font.pixelSize: 14
                        readOnly: true
                        background: Rectangle { color: "transparent" }
                        
                        Keys.onPressed: (e)=> e.accepted = true
                        Keys.onReleased:(e)=> e.accepted = true

                        MouseArea {
                            anchors.fill: parent
                            onClicked: {
                                passwordField.forceActiveFocus()
                                networkPage.keyboardOpened = true
                            }
                        }
                    }

                    property bool showPassword: false
                    
                    Image {
                        source: parent.showPassword ? "qrc:/assets/icons/eye_open.png" : "qrc:/assets/icons/eye_close.png"
                        Layout.preferredWidth: 20
                        Layout.preferredHeight: 20
                        fillMode: Image.PreserveAspectFit

                        MouseArea {
                            anchors.fill: parent
                            onClicked: parent.parent.showPassword = !parent.parent.showPassword
                        }
                    }
                }
            }

            // Error message for incorrect password
            Label {
                visible: connectionStatus === "incorrect"
                text: "Incorrect Password"
                color: "#F44336"
                font.pixelSize: 12
                Layout.fillWidth: true
                horizontalAlignment: Text.AlignHCenter
            }

            RowLayout {
                Layout.fillWidth: true
                spacing: 12

                Button {
                    text: "Cancel"
                    Layout.fillWidth: true
                    background: Rectangle {
                        color: "#F44336"
                        radius: 6
                    }
                    contentItem: Label {
                        text: parent.text
                        color: "white"
                        horizontalAlignment: Text.AlignHCenter
                        verticalAlignment: Text.AlignVCenter
                        font.pixelSize: 14
                    }
                    onClicked: {
                        networkPage.keyboardOpened = false
                        passwordField.focus = false
                        passwordDialog.close()
                        connectionStatus = ""
                    }
                }

                Button {
                    text: "Connect"
                    Layout.fillWidth: true
                    background: Rectangle {
                        color: "#2196F3"
                        radius: 6
                    }
                    contentItem: Label {
                        text: parent.text
                        color: "white"
                        horizontalAlignment: Text.AlignHCenter
                        verticalAlignment: Text.AlignVCenter
                        font.pixelSize: 14
                    }
                    onClicked: {
                        networkPage.keyboardOpened = false
                        passwordField.focus = false
                        performConnection(passwordDialog.targetSSID, passwordField.text)
                    }
                }
            }
        }
    }

    // Success Status (full screen overlay)
    Rectangle {
        visible: connectionStatus === "success"
        anchors.fill: parent
        color: "#FFFFFF"
        z: 100

        ColumnLayout {
            anchors.centerIn: parent
            spacing: 20

            Rectangle {
                Layout.alignment: Qt.AlignHCenter
                width: 80
                height: 80
                radius: 40
                color: "#4CAF50"

                Label {
                    anchors.centerIn: parent
                    text: "✓"
                    font.pixelSize: 40
                    color: "white"
                    font.bold: true
                }
            }

            Label {
                text: "Success"
                font.pixelSize: 24
                font.bold: true
                color: "#4CAF50"
                Layout.alignment: Qt.AlignHCenter
            }
        }

        Timer {
            interval: 2000
            running: connectionStatus === "success"
            onTriggered: {
                connectionStatus = ""
                passwordDialog.close()
            }
        }
    }

    // Fail Status (full screen overlay)
    Rectangle {
        visible: connectionStatus === "fail"
        anchors.fill: parent
        color: "#FFFFFF"
        z: 100

        ColumnLayout {
            anchors.centerIn: parent
            spacing: 20

            Rectangle {
                Layout.alignment: Qt.AlignHCenter
                width: 80
                height: 80
                radius: 40
                color: "#F44336"

                Label {
                    anchors.centerIn: parent
                    text: "✗"
                    font.pixelSize: 40
                    color: "white"
                    font.bold: true
                }
            }

            Label {
                text: "Fail"
                font.pixelSize: 24
                font.bold: true
                color: "#F44336"
                Layout.alignment: Qt.AlignHCenter
            }
        }

        Timer {
            interval: 2000
            running: connectionStatus === "fail"
            onTriggered: {
                connectionStatus = ""
                passwordDialog.close()
            }
        }
    }

    // Helper functions
    function connectToNetwork(network) {
        if (!wifiEnabled) return
        
        if (network.secured) {
            passwordDialog.targetSSID = network.ssid
            passwordDialog.open()
            connectionStatus = ""
            // Auto focus on password field and show keyboard
            passwordField.forceActiveFocus()
            networkPage.keyboardOpened = true
        } else {
            performConnection(network.ssid, "")
        }
    }

    function performConnection(ssid, password) {
        isConnecting = true
        connectionStatus = ""
        
        // Use real backend connection
        let success = backend.connectToNetwork(ssid, password)
        
        if (success) {
            connectionStatus = "success"
            isConnected = true
            currentSSID = ssid
            networkPage.wifiConfigured(true)
            
            // Update networks state
            for (let i = 0; i < availableNetworks.length; i++) {
                availableNetworks[i].connected = false
            }
        } else {
            connectionStatus = "incorrect"
            isConnected = false
            currentSSID = ""
            networkPage.wifiConfigured(false)
        }
        
        isConnecting = false
    }

    // Load networks from backend
    function loadNetworks() {
        let networks = backend.getAvailableNetworks()
        availableNetworks = []
        
        for (let i = 0; i < networks.length; i++) {
            let network = networks[i]
            availableNetworks.push({
                ssid: network.ssid,
                strength: Math.floor(network.signal_strength / 25), // Convert to 1-4 scale
                secured: network.security !== "Open",
                connected: false
            })
        }
    }
    
    // Initialize page
    Component.onCompleted: {
        loadNetworks()
        isConnected = backend.getWifiConnected()
        if (isConnected) {
            currentSSID = backend.getCurrentNetwork()
        }
    }

    // Click area to dismiss keyboard
    MouseArea {
        id: dismissArea
        anchors.fill: parent
        z: 999
        visible: networkPage.keyboardOpened
        propagateComposedEvents: true
        onClicked: (ev) => {
            if (ev.y < keyboard.y) {
                networkPage.keyboardOpened = false
                passwordField.focus = false
            }
        }
    }

    // Virtual keyboard
    Keyboard {
        id: keyboard
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.bottom: parent.bottom
        target: passwordField
        opened: networkPage.keyboardOpened
        z: 1000
        onOpenedChanged: {
            if (!opened) {
                networkPage.keyboardOpened = false
                passwordField.focus = false
            }
        }
    }
}
