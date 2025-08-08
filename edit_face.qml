import QtQuick 2.15
import QtQuick.Layouts 1.15
import QtQuick.Controls 2.15

Item {
    id: editFacePage
    anchors.fill: parent

    // White background
    Rectangle {
        anchors.fill: parent
        color: "#ffffff"
    }

    // Debug text to ensure page is visible
    Text {
        text: "Edit Face Page Loaded"
        color: "red"
        font.pixelSize: 20
        anchors.centerIn: parent
        visible: false // Set to true for debugging
    }

    // Properties
    property color cardBackground: "#ffffff"
    property color mutedText: "#666666"
    property color frameGray: "#cfd3d6"
    property bool showNumberKeyboard: false
    property bool searchKeyboardVisible: false
    
    // User data
    property var allUsers: [
        { name: "Tran Thi Kim Nhu", title: "Intern", birthYear: "2004", email: "nhuttk@d-soft.com.vn", phone: "012....789" },
        { name: "Vo Van Thanh", title: "Intern", birthYear: "2003", email: "thanhvv@d-soft.com.vn", phone: "098....123" },
        { name: "Quyen", title: "Intern", birthYear: "2002", email: "quyen@d-soft.com.vn", phone: "090....456" },
        { name: "Sang", title: "Intern", birthYear: "2001", email: "sang@d-soft.com.vn", phone: "091....789" },
        { name: "Hoang", title: "Intern", birthYear: "2000", email: "hoang@d-soft.com.vn", phone: "092....012" }
    ]
    
    property var filteredUsers: allUsers
    property string searchText: ""
    property var selectedUser: null

    signal backRequested()
    signal userSelected(var user)
    
    // Functions
    function performSearch() {
        if (searchText.trim() === "") {
            filteredUsers = allUsers
        } else {
            // Filter users that match search text
            var matchedUsers = allUsers.filter(function(user) {
                return user.name.toLowerCase().includes(searchText.toLowerCase())
            })
            
            // Sort matched users: exact matches first, then partial matches
            matchedUsers.sort(function(a, b) {
                var aName = a.name.toLowerCase()
                var bName = b.name.toLowerCase()
                var searchLower = searchText.toLowerCase()
                
                // Check if name starts with search text (exact match)
                var aStartsWith = aName.startsWith(searchLower)
                var bStartsWith = bName.startsWith(searchLower)
                
                if (aStartsWith && !bStartsWith) return -1
                if (!aStartsWith && bStartsWith) return 1
                
                // If both start with or both don't start with, sort alphabetically
                return aName.localeCompare(bName)
            })
            
            filteredUsers = matchedUsers
        }
    }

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
        spacing: 16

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
                MouseArea { anchors.fill: parent; onClicked: editFacePage.backRequested() }
            }

            // Page title
            Text {
                text: "Edit Face"
                font.pixelSize: 24
                font.bold: true
                color: "#1a1a1a"
            }

            Item { Layout.fillWidth: true }
        }

        // Find User section
        ColumnLayout {
            Layout.fillWidth: true
            spacing: 12

            // Find User label
            Text {
                text: "Find User"
                font.pixelSize: 16
                font.bold: true
                color: "#1a1a1a"
            }

            // Search bar
            Rectangle {
                Layout.fillWidth: true
                height: 48
                radius: 8
                color: cardBackground
                border.color: frameGray
                border.width: 1

                RowLayout {
                    anchors.fill: parent
                    anchors.leftMargin: 16
                    anchors.rightMargin: 16
                    spacing: 12

                                         TextInput {
                         id: searchInput
                         text: searchText
                         font.pixelSize: 16
                         color: mutedText
                         Layout.fillWidth: true
                         verticalAlignment: TextInput.AlignVCenter
                         readOnly: true // Make it read-only to show virtual keyboard
                         
                         MouseArea {
                             anchors.fill: parent
                             onClicked: searchKeyboardVisible = true
                         }
                     }

                                         // Search icon
                     Image {
                         source: "qrc:/assets/icons/search.png"
                         sourceSize.width: 16
                         sourceSize.height: 16
                         fillMode: Image.PreserveAspectFit
                         
                         MouseArea {
                             anchors.fill: parent
                             onClicked: performSearch()
                         }
                     }
                }
            }

            // Users label
            Text {
                text: "Users"
                font.pixelSize: 16
                font.bold: true
                color: "#1a1a1a"
            }

            // Users list or empty state
            Rectangle {
                Layout.fillWidth: true
                Layout.fillHeight: true
                radius: 8
                color: cardBackground
                border.color: frameGray
                border.width: 1

                                 // Check if we have users data
                 property bool hasUsers: filteredUsers.length > 0
                 
                 // Users ListView (when hasUsers is true)
                 ListView {
                     id: usersListView
                     anchors.fill: parent
                     anchors.margins: 8
                     visible: parent.hasUsers
                     clip: true // Prevent content from overflowing
                     boundsBehavior: Flickable.StopAtBounds // Stop scrolling at boundaries
                     model: filteredUsers

                                                                  delegate: Rectangle {
                             width: usersListView.width - 16
                             height: 80
                             radius: 8
                             color: (modelData.name.toLowerCase().includes(searchText.toLowerCase()) && searchText !== "" && index === 0) ? "#e3f2fd" : cardBackground
                             border.color: (modelData.name.toLowerCase().includes(searchText.toLowerCase()) && searchText !== "" && index === 0) ? "#2196f3" : frameGray
                             border.width: (modelData.name.toLowerCase().includes(searchText.toLowerCase()) && searchText !== "" && index === 0) ? 2 : 1
                             anchors.horizontalCenter: parent.horizontalCenter

                        RowLayout {
                            anchors.fill: parent
                            anchors.leftMargin: 16
                            anchors.rightMargin: 16
                            spacing: 12

                            // User avatar (yellow smiley)
                            Rectangle {
                                width: 50; height: 50; radius: 25
                                color: "#87ceeb"
                                border.color: "#4682b4"
                                border.width: 2

                                Text {
                                    text: "😊"
                                    anchors.centerIn: parent
                                    font.pixelSize: 24
                                }
                            }

                            // User info
                            ColumnLayout {
                                spacing: 4

                                                                 Text {
                                     text: modelData.name
                                     font.pixelSize: 16
                                     font.bold: true
                                     color: "#1a1a1a"
                                 }
                                 
                                 Text {
                                     text: modelData.title
                                     font.pixelSize: 14
                                     color: "#4682b4"
                                 }
                            }

                            Item { Layout.fillWidth: true }

                            // Arrow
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
                             onClicked: {
                                 selectedUser = modelData
                                 editFacePage.userSelected(modelData)
                             }
                         }
                    }

                    spacing: 8
                }

                // Empty state (when hasUsers is false)
                Column {
                    anchors.centerIn: parent
                    spacing: 16
                    visible: !parent.hasUsers

                    // Error icon
                    Rectangle {
                        width: 80; height: 80; radius: 40
                        color: "#e3f2fd"
                        border.color: "#2196f3"
                        border.width: 3
                        anchors.horizontalCenter: parent.horizontalCenter

                        Text {
                            text: "✕"
                            font.pixelSize: 32
                            font.bold: true
                            color: "#e74c3c"
                            anchors.centerIn: parent
                        }
                    }

                    // Error text
                    Text {
                        text: "User does not exist"
                        font.pixelSize: 18
                        font.bold: true
                        color: "#1a1a1a"
                        anchors.horizontalCenter: parent.horizontalCenter
                    }
                }
            }
        }
    }

    // Dismiss overlay (captures taps outside keyboard when visible)
    MouseArea {
        id: dismissArea
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.top: parent.top
        anchors.bottom: keyboardBar.top
        visible: searchKeyboardVisible
        enabled: searchKeyboardVisible
        onClicked: searchKeyboardVisible = false
        z: 9
    }

    // Bottom keyboard bar (no backdrop)
    Rectangle {
        id: keyboardBar
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.bottom: parent.bottom
        height: 200
        color: "#f0f0f0"
        border.color: "#cccccc"
        border.width: 1
        visible: searchKeyboardVisible
        z: 10

        // Letter keyboard
        ColumnLayout {
            anchors.fill: parent
            anchors.margins: 8
            spacing: 4
            visible: !showNumberKeyboard

            // Top row: Q W E R T Y U I O P
            RowLayout {
                Layout.fillWidth: true
                spacing: 2
                                            Repeater {
                                model: ["Q", "W", "E", "R", "T", "Y", "U", "I", "O", "P"]
                                delegate: Button {
                                    text: modelData
                                    Layout.fillWidth: true
                                    Layout.preferredHeight: 35
                                    background: Rectangle { color: "#ffffff"; border.color: "#cccccc"; border.width: 1; radius: 2 }
                                    onClicked: {
                                        searchText += text.toLowerCase()
                                        searchInput.text = searchText
                                        performSearch()
                                    }
                                }
                            }
            }

            // Middle row: A S D F G H J K L
            RowLayout {
                Layout.fillWidth: true
                spacing: 2
                Item { Layout.preferredWidth: 20 }
                                            Repeater {
                                model: ["A", "S", "D", "F", "G", "H", "J", "K", "L"]
                                delegate: Button {
                                    text: modelData
                                    Layout.fillWidth: true
                                    Layout.preferredHeight: 35
                                    background: Rectangle { color: "#ffffff"; border.color: "#cccccc"; border.width: 1; radius: 2 }
                                    onClicked: {
                                        searchText += text.toLowerCase()
                                        searchInput.text = searchText
                                        performSearch()
                                    }
                                }
                            }
                Item { Layout.preferredWidth: 20 }
            }

            // Bottom row: Shift Z X C V B N M Backspace
            RowLayout {
                Layout.fillWidth: true
                spacing: 2
                Button {
                    text: "⇧"
                    Layout.preferredWidth: 50
                    Layout.preferredHeight: 35
                    background: Rectangle { color: "#ffffff"; border.color: "#cccccc"; border.width: 1; radius: 2 }
                    onClicked: {
                        if (searchInput.text.length > 0) {
                            var lastChar = searchInput.text.slice(-1)
                            if (lastChar === lastChar.toUpperCase()) {
                                searchInput.text = searchInput.text.slice(0, -1) + lastChar.toLowerCase()
                            } else {
                                searchInput.text = searchInput.text.slice(0, -1) + lastChar.toUpperCase()
                            }
                        }
                    }
                }
                Repeater {
                    model: ["Z", "X", "C", "V", "B", "N", "M"]
                    delegate: Button {
                        text: modelData
                        Layout.fillWidth: true
                        Layout.preferredHeight: 35
                        background: Rectangle { color: "#ffffff"; border.color: "#cccccc"; border.width: 1; radius: 2 }
                        onClicked: {
                            searchText += text.toLowerCase()
                            searchInput.text = searchText
                            performSearch()
                        }
                    }
                }
                Button {
                    text: "⌫"
                    Layout.preferredWidth: 50
                    Layout.preferredHeight: 35
                    background: Rectangle { color: "#ffffff"; border.color: "#cccccc"; border.width: 1; radius: 2 }
                    onClicked: { 
                        if (searchText.length > 0) {
                            searchText = searchText.slice(0, -1)
                            searchInput.text = searchText
                            performSearch()
                        }
                    }
                }
            }

            // Bottom row: 123 Space Return
            RowLayout {
                Layout.fillWidth: true
                spacing: 2
                Button {
                    text: "123"
                    Layout.preferredWidth: 50
                    Layout.preferredHeight: 35
                    background: Rectangle { color: "#3498db"; border.color: "#cccccc"; border.width: 1; radius: 2 }
                    contentItem: Text { text: parent.text; color: "#ffffff"; horizontalAlignment: Text.AlignHCenter; verticalAlignment: Text.AlignVCenter }
                    onClicked: showNumberKeyboard = true
                }
                Button {
                    text: "Space"
                    Layout.fillWidth: true
                    Layout.preferredHeight: 35
                    background: Rectangle { color: "#ffffff"; border.color: "#cccccc"; border.width: 1; radius: 2 }
                    onClicked: {
                        searchText += " "
                        searchInput.text = searchText
                        performSearch()
                    }
                }
                Button {
                    text: "Return"
                    Layout.preferredWidth: 70
                    Layout.preferredHeight: 35
                    background: Rectangle { color: "#ffffff"; border.color: "#cccccc"; border.width: 1; radius: 2 }
                    onClicked: searchKeyboardVisible = false
                }
            }
        }

        // Number keyboard
        ColumnLayout {
            anchors.fill: parent
            anchors.margins: 8
            spacing: 4
            visible: showNumberKeyboard && searchKeyboardVisible

            // Top row: 1 2 3 4 5 6 7 8 9 0
            RowLayout {
                Layout.fillWidth: true
                spacing: 2
                                            Repeater {
                                model: ["1", "2", "3", "4", "5", "6", "7", "8", "9", "0"]
                                delegate: Button {
                                    text: modelData
                                    Layout.fillWidth: true
                                    Layout.preferredHeight: 35
                                    background: Rectangle { color: "#ffffff"; border.color: "#cccccc"; border.width: 1; radius: 2 }
                                    onClicked: {
                                        searchText += text
                                        searchInput.text = searchText
                                        performSearch()
                                    }
                                }
                            }
            }

            // Middle row: - / : ; ( ) $ & @ "
            RowLayout {
                Layout.fillWidth: true
                spacing: 2
                                            Repeater {
                                model: ["-", "/", ":", ";", "(", ")", "$", "&", "@", "\""]
                                delegate: Button {
                                    text: modelData
                                    Layout.fillWidth: true
                                    Layout.preferredHeight: 35
                                    background: Rectangle { color: "#ffffff"; border.color: "#cccccc"; border.width: 1; radius: 2 }
                                    onClicked: {
                                        searchText += text
                                        searchInput.text = searchText
                                        performSearch()
                                    }
                                }
                            }
            }

                            // Bottom row: . , ? ! ' Backspace
                RowLayout {
                    Layout.fillWidth: true
                    spacing: 2
                    Repeater {
                        model: [".", ",", "?", "!", "'"]
                        delegate: Button {
                            text: modelData
                            Layout.fillWidth: true
                            Layout.preferredHeight: 35
                            background: Rectangle { color: "#ffffff"; border.color: "#cccccc"; border.width: 1; radius: 2 }
                            onClicked: {
                                searchText += text
                                searchInput.text = searchText
                                performSearch()
                            }
                        }
                    }
                    Button {
                        text: "⌫"
                        Layout.preferredWidth: 50
                        Layout.preferredHeight: 35
                        background: Rectangle { color: "#ffffff"; border.color: "#cccccc"; border.width: 1; radius: 2 }
                        onClicked: { 
                            if (searchText.length > 0) {
                                searchText = searchText.slice(0, -1)
                                searchInput.text = searchText
                                performSearch()
                            }
                        }
                    }
                }

            // Bottom row: ABC Space Return
            RowLayout {
                Layout.fillWidth: true
                spacing: 2
                Button {
                    text: "ABC"
                    Layout.preferredWidth: 50
                    Layout.preferredHeight: 35
                    background: Rectangle { color: "#3498db"; border.color: "#cccccc"; border.width: 1; radius: 2 }
                    contentItem: Text { text: parent.text; color: "#ffffff"; horizontalAlignment: Text.AlignHCenter; verticalAlignment: Text.AlignVCenter }
                    onClicked: showNumberKeyboard = false
                }
                Button {
                    text: "Space"
                    Layout.fillWidth: true
                    Layout.preferredHeight: 35
                    background: Rectangle { color: "#ffffff"; border.color: "#cccccc"; border.width: 1; radius: 2 }
                    onClicked: {
                        searchText += " "
                        searchInput.text = searchText
                        performSearch()
                    }
                }
                Button {
                    text: "Return"
                    Layout.preferredWidth: 70
                    Layout.preferredHeight: 35
                    background: Rectangle { color: "#ffffff"; border.color: "#cccccc"; border.width: 1; radius: 2 }
                    onClicked: searchKeyboardVisible = false
                }
            }
        }
    }
}
