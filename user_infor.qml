import QtQuick 2.15
import QtQuick.Layouts 1.15
import QtQuick.Controls 2.15

Item {
    id: userInfoPage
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
    
    // User data (will be passed from edit_face.qml)
    property var userData: {
        "name": "Kim Nhu",
        "title": "Intern", 
        "birthYear": "2004",
        "email": "nhuttk@d-soft.com.vn",
        "phone": "012....789"
    }
    
    signal backRequested()
    signal editRequested()
    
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

        // Time centered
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

        // Wi-Fi icon on the right
        Image {
            id: wifiIcon
            source: "qrc:/assets/icons/wifi.png"
            anchors.right: parent.right
            anchors.verticalCenter: parent.verticalCenter
            sourceSize.width: 50
            sourceSize.height: 50
            fillMode: Image.PreserveAspectFit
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
        spacing: 20
        
        // Page header with back button and title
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
                MouseArea { anchors.fill: parent; onClicked: userInfoPage.backRequested() }
            }
            
            // Page title
            Text {
                text: "User Information"
                font.pixelSize: 24
                font.bold: true
                color: "#1a1a1a"
            }
            
            Item { Layout.fillWidth: true }
        }
        
        // User Profile Section
        RowLayout {
            Layout.fillWidth: true
            spacing: 16
            
            // User Avatar
            Item {
                Layout.preferredWidth: 80
                Layout.preferredHeight: 80
                
                // Head (yellow circle)
                Rectangle {
                    width: 60; height: 60; radius: 30
                    color: "#ffeb3b"
                    border.color: "#1a1a1a"
                    border.width: 2
                    anchors.top: parent.top
                    anchors.horizontalCenter: parent.horizontalCenter
                    
                    // Face
                    Text {
                        text: "😊"
                        anchors.centerIn: parent
                        font.pixelSize: 30
                    }
                }
                
                // Body (light blue)
                Rectangle {
                    width: 40; height: 30; radius: 20
                    color: "#87ceeb"
                    anchors.bottom: parent.bottom
                    anchors.horizontalCenter: parent.horizontalCenter
                }
            }
            
            // User Name
            Text {
                text: userData.name
                font.pixelSize: 28
                font.bold: true
                color: "#1a1a1a"
            }
            
            Item { Layout.fillWidth: true }
        }
        
        // Information Box
        Rectangle {
            Layout.fillWidth: true
            Layout.preferredHeight: 200
            radius: 8
            color: cardBackground
            border.color: frameGray
            border.width: 1
            
            ColumnLayout {
                anchors.fill: parent
                anchors.margins: 16
                spacing: 12
                
                // Position
                RowLayout {
                    Layout.fillWidth: true
                    Text {
                        text: "Vi tri :"
                        font.pixelSize: 16
                        color: mutedText
                        Layout.preferredWidth: 80
                    }
                    Text {
                        text: userData.title
                        font.pixelSize: 16
                        color: "#1a1a1a"
                        Layout.fillWidth: true
                    }
                }
                
                // Birth Year
                RowLayout {
                    Layout.fillWidth: true
                    Text {
                        text: "Nam sinh :"
                        font.pixelSize: 16
                        color: mutedText
                        Layout.preferredWidth: 80
                    }
                    Text {
                        text: userData.birthYear
                        font.pixelSize: 16
                        color: "#1a1a1a"
                        Layout.fillWidth: true
                    }
                }
                
                // Email
                RowLayout {
                    Layout.fillWidth: true
                    Text {
                        text: "Gmail :"
                        font.pixelSize: 16
                        color: mutedText
                        Layout.preferredWidth: 80
                    }
                    Text {
                        text: userData.email
                        font.pixelSize: 16
                        color: "#1a1a1a"
                        Layout.fillWidth: true
                    }
                }
                
                // Phone
                RowLayout {
                    Layout.fillWidth: true
                    Text {
                        text: "Sdt :"
                        font.pixelSize: 16
                        color: mutedText
                        Layout.preferredWidth: 80
                    }
                    Text {
                        text: userData.phone
                        font.pixelSize: 16
                        color: "#1a1a1a"
                        Layout.fillWidth: true
                    }
                }
            }
        }
        
        Item { Layout.fillHeight: true }
        
        // Edit Button
        Button {
            Layout.fillWidth: true
            Layout.preferredHeight: 48
            text: "Edit"
            font.pixelSize: 18
            font.bold: true
            background: Rectangle {
                color: "#3498db"
                radius: 8
            }
            contentItem: Text {
                text: parent.text
                color: "#ffffff"
                horizontalAlignment: Text.AlignHCenter
                verticalAlignment: Text.AlignVCenter
                font: parent.font
            }
            onClicked: userInfoPage.editRequested()
        }
    }
}
