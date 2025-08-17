// ui/pages/History.qml
import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import "../components"

Item {
    id: historyPage
    signal backRequested()
    
    property bool wifiConnected: true // Will be set from parent

    // Mock history data with more entries for testing scroll
    property var historyData: [
        {
            name: "Nguyen Van A",
            time: "8:32:04",
            avatar: "qrc:/assets/images/user.png",
            type: "checkin",
            status: "success",
            date: "2024-01-15"
        },
        {
            name: "Nguyen Van A", 
            time: "8:45:12",
            avatar: "qrc:/assets/images/user.png",
            type: "checkout",
            status: "success",
            date: "2024-01-15"
        },
        {
            name: "Tran Thi B",
            time: "9:15:22", 
            avatar: "qrc:/assets/images/user.png",
            type: "checkin",
            status: "success",
            date: "2024-01-15"
        },
        {
            name: "Le Van C",
            time: "9:45:18",
            avatar: "qrc:/assets/images/user.png", 
            type: "checkin",
            status: "failed",
            date: "2024-01-15"
        },
        {
            name: "Pham Thi D",
            time: "10:12:45",
            avatar: "qrc:/assets/images/user.png",
            type: "checkin", 
            status: "success",
            date: "2024-01-15"
        },
        {
            name: "Hoang Van E",
            time: "10:33:21",
            avatar: "qrc:/assets/images/user.png",
            type: "checkin",
            status: "success", 
            date: "2024-01-15"
        },
        {
            name: "Vu Thi F",
            time: "11:05:33",
            avatar: "qrc:/assets/images/user.png",
            type: "checkout",
            status: "failed",
            date: "2024-01-15"
        },
        {
            name: "Do Van G",
            time: "11:22:15",
            avatar: "qrc:/assets/images/user.png",
            type: "checkin",
            status: "success",
            date: "2024-01-15"
        },
        {
            name: "Bui Thi H",
            time: "12:01:44",
            avatar: "qrc:/assets/images/user.png",
            type: "checkout",
            status: "success",
            date: "2024-01-15"
        },
        {
            name: "Dang Van I",
            time: "12:33:08",
            avatar: "qrc:/assets/images/user.png",
            type: "checkin",
            status: "failed",
            date: "2024-01-15"
        },
        {
            name: "Luu Thi K",
            time: "13:15:52",
            avatar: "qrc:/assets/images/user.png",
            type: "checkin",
            status: "success",
            date: "2024-01-15"
        },
        {
            name: "Cao Van L",
            time: "13:42:19",
            avatar: "qrc:/assets/images/user.png",
            type: "checkout",
            status: "success",
            date: "2024-01-15"
        },
        {
            name: "Mai Thi M",
            time: "14:08:37",
            avatar: "qrc:/assets/images/user.png",
            type: "checkin",
            status: "success",
            date: "2024-01-15"
        },
        {
            name: "Ngo Van N",
            time: "14:25:41",
            avatar: "qrc:/assets/images/user.png",
            type: "checkout",
            status: "failed",
            date: "2024-01-15"
        },
        {
            name: "Ta Thi O",
            time: "15:03:26",
            avatar: "qrc:/assets/images/user.png",
            type: "checkin",
            status: "success",
            date: "2024-01-15"
        },
        {
            name: "Ly Van P",
            time: "15:31:14",
            avatar: "qrc:/assets/images/user.png",
            type: "checkout",
            status: "success",
            date: "2024-01-15"
        },
        {
            name: "Dinh Thi Q",
            time: "16:07:58",
            avatar: "qrc:/assets/images/user.png",
            type: "checkin",
            status: "success",
            date: "2024-01-15"
        },
        {
            name: "Truong Van R",
            time: "16:44:32",
            avatar: "qrc:/assets/images/user.png",
            type: "checkout",
            status: "success",
            date: "2024-01-15"
        },
        {
            name: "Huynh Thi S",
            time: "17:12:05",
            avatar: "qrc:/assets/images/user.png",
            type: "checkout",
            status: "failed",
            date: "2024-01-15"
        },
        {
            name: "Quach Van T",
            time: "17:55:43",
            avatar: "qrc:/assets/images/user.png",
            type: "checkout",
            status: "success",
            date: "2024-01-15"
        }
    ]

    HeaderBar {
        id: header
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.top: parent.top
        wifiConnected: historyPage.wifiConnected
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
            onClicked: historyPage.backRequested()
        }

        Label {
            text: "History"
            font.pixelSize: 20
            font.bold: true
            color: "#333"
            Layout.alignment: Qt.AlignVCenter
        }

        Item { Layout.fillWidth: true }

        // Filter/Search button (optional)
        ToolButton {
            Layout.preferredWidth: 40
            Layout.preferredHeight: 40
            background: Rectangle { radius: width/2; color: "#E3F2FD"; border.color: "#1976D2" }
            contentItem: Label {
                text: "⟳"
                font.pixelSize: 18
                horizontalAlignment: Text.AlignHCenter
                verticalAlignment: Text.AlignVCenter
                color: "#1976D2"
            }
            onClicked: refreshHistory()
        }
    }

    // History List
    ScrollView {
        id: scrollView
        anchors.top: titleRow.bottom
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.bottom: parent.bottom
        anchors.margins: 16
        clip: true
        
        // Enable smooth scrolling - Remove these lines that cause grouped property error

        ListView {
            id: historyList
            spacing: 2
            model: historyData
            
            // Smooth scrolling properties
            boundsBehavior: Flickable.DragOverBounds
            boundsMovement: Flickable.StopAtBounds
            flickDeceleration: 1500
            maximumFlickVelocity: 2000
            
            // Enable caching for better performance
            cacheBuffer: 320
            
            // Add margins for better visual spacing
            topMargin: 8
            bottomMargin: 8

            delegate: Rectangle {
                id: historyItem
                width: historyList.width
                height: 60
                color: getBackgroundColor(modelData.type, modelData.status)
                border.width: 0

                // Left border color indicator
                Rectangle {
                    anchors.left: parent.left
                    anchors.top: parent.top
                    anchors.bottom: parent.bottom
                    width: 4
                    color: getBorderColor(modelData.type, modelData.status)
                }

                RowLayout {
                    anchors.fill: parent
                    anchors.leftMargin: 16
                    anchors.rightMargin: 16
                    anchors.topMargin: 8
                    anchors.bottomMargin: 8
                    spacing: 12

                    // Avatar
                    Rectangle {
                        Layout.preferredWidth: 44
                        Layout.preferredHeight: 44
                        radius: 22
                        color: "#F5F5F5"
                        border.color: "#E0E0E0"
                        border.width: 1
                        clip: true

                        Image {
                            anchors.fill: parent
                            anchors.margins: 2
                            source: modelData.avatar
                            fillMode: Image.PreserveAspectCrop
                        }
                    }

                    // Name and details
                    ColumnLayout {
                        Layout.fillWidth: true
                        spacing: 2

                        Label {
                            text: modelData.name
                            font.pixelSize: 16
                            font.bold: true
                            color: "#333"
                        }

                        RowLayout {
                            spacing: 8

                            Label {
                                text: getStatusText(modelData.type, modelData.status)
                                font.pixelSize: 12
                                color: getTextColor(modelData.type, modelData.status)
                            }

                            Label {
                                text: "•"
                                font.pixelSize: 12
                                color: "#999"
                            }

                            Label {
                                text: modelData.date
                                font.pixelSize: 12
                                color: "#666"
                            }
                        }
                    }

                    // Time
                    Label {
                        text: modelData.time
                        font.pixelSize: 14
                        font.bold: true
                        color: "#333"
                        Layout.alignment: Qt.AlignVCenter
                    }

                    // Status icon
                    Image {
                        Layout.preferredWidth: 20
                        Layout.preferredHeight: 20
                        source: getStatusIcon(modelData.type, modelData.status)
                        fillMode: Image.PreserveAspectFit
                        visible: modelData.status === "failed"
                    }
                }

                // Hover effect
                MouseArea {
                    anchors.fill: parent
                    hoverEnabled: true
                    onEntered: parent.opacity = 0.8
                    onExited: parent.opacity = 1.0
                    onClicked: {
                        console.log("Clicked on:", modelData.name, modelData.type, modelData.time)
                        // Could open detail view here
                    }
                }
            }
        }
    }
    
    // Custom scroll bar as separate component
    ScrollBar {
        id: verticalScrollBar
        anchors.right: scrollView.right
        anchors.top: scrollView.top
        anchors.bottom: scrollView.bottom
        anchors.rightMargin: 2
        
        policy: ScrollBar.AlwaysOn
        orientation: Qt.Vertical
        size: scrollView.height / historyList.contentHeight
        position: historyList.contentY / historyList.contentHeight
        
        onPositionChanged: {
            if (pressed) {
                historyList.contentY = position * historyList.contentHeight
            }
        }
        
        background: Rectangle {
            color: "#F0F0F0"
            radius: 4
            width: 8
        }
        
        contentItem: Rectangle {
            color: verticalScrollBar.pressed ? "#888888" : "#CCCCCC"
            radius: 4
            width: 8
            
            Behavior on color {
                ColorAnimation { duration: 150 }
            }
        }
    }

    // Remove scroll position indicator since we have custom scroll bar

    // Scroll to top button (appears when scrolled down)
    Rectangle {
        id: scrollToTopButton
        visible: historyList.contentY > 200
        anchors.right: parent.right
        anchors.bottom: parent.bottom
        anchors.rightMargin: 60  // More space to avoid scroll bar
        anchors.bottomMargin: 20
        width: 48
        height: 48
        radius: 24
        color: "#2196F3"
        border.color: "#1976D2"
        border.width: 1
        z: 10
        
        // Shadow effect
        Rectangle {
            anchors.fill: parent
            anchors.topMargin: 2
            radius: parent.radius
            color: "#000000"
            opacity: 0.1
            z: -1
        }
        
        Label {
            anchors.centerIn: parent
            text: "↑"
            font.pixelSize: 20
            font.bold: true
            color: "white"
        }
        
        MouseArea {
            anchors.fill: parent
            onClicked: {
                scrollAnimation.to = 0
                scrollAnimation.start()
            }
        }
        
        // Fade in/out animation
        Behavior on visible {
            NumberAnimation { 
                property: "opacity"
                duration: 200
                easing.type: Easing.InOutQuad
            }
        }
    }
    
    // Smooth scroll to top animation
    NumberAnimation {
        id: scrollAnimation
        target: historyList
        property: "contentY"
        duration: 500
        easing.type: Easing.OutCubic
    }

    // Helper functions for styling
    function getBackgroundColor(type, status) {
        if (status === "failed") {
            return "#FFEBEE" // Light red
        }
        
        switch(type) {
            case "checkin":
                return "#E8F5E8" // Light green
            case "checkout": 
                return "#FFF3E0" // Light orange
            default:
                return "#F5F5F5" // Light gray
        }
    }

    function getBorderColor(type, status) {
        if (status === "failed") {
            return "#F44336" // Red
        }
        
        switch(type) {
            case "checkin":
                return "#4CAF50" // Green
            case "checkout":
                return "#FF9800" // Orange
            default:
                return "#9E9E9E" // Gray
        }
    }

    function getTextColor(type, status) {
        if (status === "failed") {
            return "#D32F2F" // Dark red
        }
        
        switch(type) {
            case "checkin":
                return "#2E7D32" // Dark green
            case "checkout":
                return "#F57C00" // Dark orange
            default:
                return "#616161" // Dark gray
        }
    }

    function getStatusText(type, status) {
        if (status === "failed") {
            return type === "checkin" ? "Check-in Failed" : "Check-out Failed"
        }
        
        switch(type) {
            case "checkin":
                return "Check-in Success"
            case "checkout":
                return "Check-out Success"
            default:
                return "Unknown"
        }
    }

    function getStatusIcon(type, status) {
        if (status === "failed") {
            return "qrc:/assets/icons/portrait-circle.png" // Error icon
        }
        return "qrc:/assets/icons/success-check.png" // Success icon
    }

    function refreshHistory() {
        console.log("Refreshing history...")
        // In real implementation, this would fetch latest data
        // For now, we can shuffle the existing data
        
        // Simple refresh animation
        refreshAnimation.start()
        
        // Scroll to top after refresh
        scrollToTop()
    }
    
    function scrollToTop() {
        scrollAnimation.to = 0
        scrollAnimation.start()
    }
    
    function scrollToBottom() {
        scrollAnimation.to = historyList.contentHeight - historyList.height
        scrollAnimation.start()
    }

    // Refresh animation
    SequentialAnimation {
        id: refreshAnimation
        
        PropertyAnimation {
            target: historyList
            property: "opacity"
            from: 1.0
            to: 0.5
            duration: 200
        }
        
        PropertyAnimation {
            target: historyList
            property: "opacity" 
            from: 0.5
            to: 1.0
            duration: 200
        }
    }

    // Filter controls (can be expanded)
    property string filterType: "all" // all, checkin, checkout, failed
    property string filterDate: "today" // today, week, month, all

    function applyFilters() {
        // This would filter the historyData based on current filters
        // For now just a placeholder
        console.log("Applying filters:", filterType, filterDate)
    }
    
    // Keyboard navigation support
    focus: true
    Keys.onPressed: (event) => {
        switch(event.key) {
            case Qt.Key_Home:
                scrollToTop()
                event.accepted = true
                break
            case Qt.Key_End:
                scrollToBottom() 
                event.accepted = true
                break
            case Qt.Key_PageUp:
                historyList.contentY = Math.max(0, historyList.contentY - historyList.height * 0.8)
                event.accepted = true
                break
            case Qt.Key_PageDown:
                historyList.contentY = Math.min(historyList.contentHeight - historyList.height, 
                                               historyList.contentY + historyList.height * 0.8)
                event.accepted = true
                break
            case Qt.Key_F5:
                refreshHistory()
                event.accepted = true
                break
        }
    }
}
