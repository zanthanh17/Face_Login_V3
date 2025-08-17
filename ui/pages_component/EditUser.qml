// ui/pages/EditUser.qml
import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import "../components"    // HeaderBar.qml + Keyboard.qml

Item {
    id: page
    signal backRequested()
    signal userClicked(string userId, string userName, string userDepartment, url userAvatar)

    property bool keyboardOpened: false
    property int filteredCount: 0
    property bool wifiConnected: true // Will be set from parent

    function recomputeFilteredCount() {
        const key = (searchField.text || "").toLowerCase()
        let n = 0
        for (let i = 0; i < userModel.count; ++i) {
            const it = userModel.get(i)
            const ok =
                key.length === 0 ||
                it.name.toLowerCase().indexOf(key) !== -1 ||
                it.uid.toLowerCase().indexOf(key)  !== -1
            if (ok) n++
        }
        filteredCount = n
    }

    HeaderBar {
        id: header
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.top: parent.top
        wifiConnected: page.wifiConnected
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
            onClicked: page.backRequested()
        }

        Label {
            text: "Edit Face"
            font.pixelSize: 20
            font.bold: true
            color: "#333"
            Layout.alignment: Qt.AlignVCenter
        }
    }

    ColumnLayout {
        id: body
        anchors.top: titleRow.bottom
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.bottom: parent.bottom
        anchors.margins: 16
        spacing: 10

        Label { text: "Find User"; font.pixelSize: 14; color: "#333" }

        // ô tìm + nút kính lúp
        Rectangle {
            Layout.fillWidth: true
            height: 38
            radius: 8
            color: "#FFFFFF"
            border.color: "#C9CED6"

            RowLayout {
                anchors.fill: parent
                anchors.margins: 6
                spacing: 6

                TextField {
                    id: searchField
                    Layout.fillWidth: true
                    placeholderText: "Type name or ID..."
                    readOnly: true
                    Keys.onPressed: (e)=> e.accepted = true
                    Keys.onReleased:(e)=> e.accepted = true
                    onTextChanged: page.recomputeFilteredCount()

                    MouseArea {
                        anchors.fill: parent
                        onClicked: {
                            searchField.forceActiveFocus()
                            page.keyboardOpened = true
                        }
                    }
                }
            }
        }

        Label { text: "Users"; font.pixelSize: 14; color: "#333"; topPadding: 6 }

        // ===== List khi có kết quả =====
        ListView {
            id: listView
            visible: page.filteredCount > 0
            Layout.fillWidth: true
            Layout.fillHeight: true
            clip: true
            spacing: 10

            model: ListModel {
                id: userModel
            }

            // cập nhật filteredCount khi mới vào trang
            Component.onCompleted: {
                page.recomputeFilteredCount()
                loadUsersFromBackend()
            }

            delegate: Item {
                width: listView.width
                height: visible ? 66 : 0

                property string key: searchField.text.toLowerCase()
                visible: key.length === 0
                         || name.toLowerCase().indexOf(key) !== -1
                         || uid.toLowerCase().indexOf(key)  !== -1

                Rectangle {
                    anchors.left: parent.left
                    anchors.right: parent.right
                    anchors.verticalCenter: parent.verticalCenter
                    height: 60
                    radius: 16
                    color: "#FFFFFF"
                    border.color: "#C9CED6"
                    antialiasing: true

                    RowLayout {
                        anchors.fill: parent
                        anchors.margins: 12
                        spacing: 12

                        Rectangle {
                            width: 36; height: 36; radius: 18
                            color: "#EAF2FF"; border.color: "#D2D7DE"
                            Image { anchors.fill: parent; anchors.margins: 3
                                    source: avatar; fillMode: Image.PreserveAspectFit }
                        }

                        ColumnLayout {
                            Layout.fillWidth: true
                            spacing: 2
                            Label { text: name; font.bold: true; color: "#333" }
                            Label { text: uid + " • " + dept; color: "#666"; font.pixelSize: 12 }
                        }

                        Label { text: "\u203A"; font.pixelSize: 20; color: "#333"; verticalAlignment: Text.AlignVCenter }
                    }

                    MouseArea {
                        anchors.fill: parent
                        cursorShape: Qt.PointingHandCursor
                        onClicked: page.userClicked(uid, name, dept, avatar)
                    }
                }
            }

            ScrollBar.vertical: ScrollBar { policy: ScrollBar.AsNeeded }
            footer: Item { height: 8; width: 1 }
        }

        // ===== Empty state khi không có user =====
        Column {
            visible: page.filteredCount === 0
            Layout.fillWidth: true
            Layout.fillHeight: true
            spacing: 8
            anchors.horizontalCenter: parent.horizontalCenter

            Label {
                text: "User does not exist"
                color: "#666"
                font.pixelSize: 14
                horizontalAlignment: Text.AlignHCenter
                width: parent.width
            }
            Image {
                source: "qrc:/assets/icons/empty_search.png" // đặt icon như hình mẫu
                width: 120; height: 120
                fillMode: Image.PreserveAspectFit
                anchors.horizontalCenter: parent.horizontalCenter
            }
        }
    }

    // Click ngoài khu vực keyboard để tắt
    MouseArea {
        id: dismissArea
        anchors.fill: parent
        z: 999
        visible: page.keyboardOpened
        propagateComposedEvents: true
        onClicked: (ev) => {
            if (ev.y < keyboard.y) {
                page.keyboardOpened = false
                searchField.focus = false
            }
        }
    }

    // Bàn phím ảo
    Keyboard {
        id: keyboard
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.bottom: parent.bottom
        target: searchField
        opened: page.keyboardOpened
        z: 1000
        // khi nhấn return trong Keyboard.qml sẽ set opened=false,
        // ở đây mình đồng bộ lại:
        onOpenedChanged: if (!opened) { page.keyboardOpened = false; searchField.focus = false }
    }
}
