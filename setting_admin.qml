import QtQuick 2.15
import QtQuick.Layouts 1.15
import QtQuick.Controls 2.15

Item {
    id: settingAdminPage
    anchors.fill: parent
    
    // White background
    Rectangle {
        anchors.fill: parent
        color: "#ffffff"
    }
    
    // Properties
    property color cardBackground: "#ffffff"
    property color mutedText: "#666666"
    property color frameGray: "#cfd3d6"
    
    signal backRequested()
    signal editFaceRequested()
    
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
                onClicked: loginPage.openSettingsRequested()
            }
        }
    }
    
    // Content area
    ColumnLayout {
        anchors {
            top: header.bottom
            left: parent.left
            right: parent.right
            bottom: parent.bottom
            leftMargin: 16
            rightMargin: 16
            topMargin: 20
        }
        spacing: 16
        
        // User info section
        RowLayout {
            Layout.fillWidth: true
            spacing: 12
            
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
                MouseArea { anchors.fill: parent; onClicked: settingAdminPage.backRequested() }
            }
            
            // User avatar
            Rectangle {
                width: 50; height: 50; radius: 25
                color: "#e0e0e0"
                border.color: "#cccccc"
                border.width: 2
                
                // Placeholder for user image
                Text {
                    text: "👤"
                    anchors.centerIn: parent
                    font.pixelSize: 30
                }
            }
            
            // Greeting text
            Text {
                text: "Hello, Admin"
                font.pixelSize: 24
                font.bold: true
                color: "#1a1a1a"
            }
            
            Item { Layout.fillWidth: true }
        }
        
        // Settings options
        ColumnLayout {
            Layout.fillWidth: true
            spacing: 12
            
            // Edit User Info - Image
            Image {
                source: "qrc:/assets/icons/edit_face.png" // Replace with actual image path
                Layout.fillWidth: true
                Layout.preferredHeight: 60
                fillMode: Image.PreserveAspectFit
                
                MouseArea {
                    anchors.fill: parent
                    hoverEnabled: true
                    cursorShape: Qt.PointingHandCursor
                    onClicked: editFaceRequested()
                }
            }
            
            // Network Settings - Image
            Image {
                source: "qrc:/assets/icons/edit_network.png" // Replace with actual image path
                Layout.fillWidth: true
                Layout.preferredHeight: 60
                fillMode: Image.PreserveAspectFit
                
                MouseArea {
                    anchors.fill: parent
                    hoverEnabled: true
                    cursorShape: Qt.PointingHandCursor
                    onClicked: console.log("Network Settings clicked")
                }
            }
            
            // Box Settings
            Rectangle {
                Layout.fillWidth: true
                height: 60
                radius: 8
                color: cardBackground
                border.color: frameGray
                border.width: 1
                
                RowLayout {
                    anchors.fill: parent
                    anchors.leftMargin: 16
                    anchors.rightMargin: 16
                    spacing: 12
                    
                    // Gear icon
                    Rectangle {
                        width: 32; height: 32; radius: 4
                        color: "#f39c12"
                        border.color: "#e67e22"
                        border.width: 2
                        
                        Text {
                            text: "⚙️"
                            anchors.centerIn: parent
                            font.pixelSize: 16
                        }
                    }
                    
                    Text {
                        text: "Box Settings"
                        font.pixelSize: 16
                        color: "#1a1a1a"
                    }
                    
                    Item { Layout.fillWidth: true }
                    
                    Text {
                        text: ">"
                        font.pixelSize: 18
                        color: "#666666"
                    }
                }
                
                MouseArea {
                    anchors.fill: parent
                    hoverEnabled: true
                    cursorShape: Qt.PointingHandCursor
                    onClicked: console.log("Box Settings clicked")
                }
            }
            
            // Logs and Performance
            Rectangle {
                Layout.fillWidth: true
                height: 60
                radius: 8
                color: cardBackground
                border.color: frameGray
                border.width: 1
                
                RowLayout {
                    anchors.fill: parent
                    anchors.leftMargin: 16
                    anchors.rightMargin: 16
                    spacing: 12
                    
                    // Document icon
                    Rectangle {
                        width: 32; height: 32; radius: 4
                        color: "#e74c3c"
                        border.color: "#c0392b"
                        border.width: 2
                        
                        Text {
                            text: "📄"
                            anchors.centerIn: parent
                            font.pixelSize: 16
                        }
                    }
                    
                    Text {
                        text: "Logs and Performance"
                        font.pixelSize: 16
                        color: "#1a1a1a"
                    }
                    
                    Item { Layout.fillWidth: true }
                    
                    Text {
                        text: ">"
                        font.pixelSize: 18
                        color: "#666666"
                    }
                }
                
                MouseArea {
                    anchors.fill: parent
                    hoverEnabled: true
                    cursorShape: Qt.PointingHandCursor
                    onClicked: console.log("Logs and Performance clicked")
                }
            }
        }
    }
}
