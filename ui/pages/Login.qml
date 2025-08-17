// Login.qml
import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import QtMultimedia
import "../dialogs"

Item {
    id: loginPage
    signal openSettingsRequested()
    // Expose function to deactivate camera from outside if needed
    function deactivateCamera() { if (cam) cam.active = false }

    // ====== dialogs ======
    DialogSuccess { id: dlgSuccess; anchors.centerIn: parent }
    DialogFailed  { id: dlgFailed;  anchors.centerIn: parent }

    // ====== top bar ======
    Rectangle {
        id: topBar
        height: 52
        width: parent.width
        color: "transparent"
        anchors.top: parent.top

        RowLayout {
            anchors.fill: parent
            anchors.margins: 10
            spacing: 8

            Image {
                source: "qrc:/assets/icons/logo.png"
                fillMode: Image.PreserveAspectFit
                Layout.preferredWidth: 28
                Layout.preferredHeight: 28
                Layout.alignment: Qt.AlignVCenter
            }

            Label {
                id: clockLabel
                text: Qt.formatTime(new Date(), "h:mm AP")
                font.bold: true
                font.pointSize: 18
                Layout.fillWidth: true
                Layout.alignment: Qt.AlignVCenter
                horizontalAlignment: Text.AlignHCenter
            }

            ToolButton {
                icon.source: "qrc:/assets/icons/setting.png"
                Layout.preferredWidth: 28
                Layout.preferredHeight: 28
                onClicked: loginPage.openSettingsRequested()
            }
        }

        Timer {
            interval: 1000; running: true; repeat: true
            onTriggered: clockLabel.text = Qt.formatTime(new Date(), "h:mm AP")
        }
    }

    // ====== camera & overlay ======
    Rectangle {
        id: cameraFrame
        anchors {
            top: topBar.bottom
            left: parent.left
            right: parent.right
            bottom: parent.bottom
            margins: 16
        }
        radius: 8
        color: "#EDEFF2"
        border.color: "#C8CCD4"

        Camera {
            id: cam
            active: true
            onErrorOccurred: console.warn("Camera error:", errorString)
        }
        CaptureSession { id: cap; camera: cam; videoOutput: preview }
        VideoOutput {
            id: preview
            anchors.fill: parent
            fillMode: VideoOutput.PreserveAspectCrop
        }

        Image {
            anchors.centerIn: parent
            width: parent.width * 0.78
            height: parent.height * 0.78
            fillMode: Image.PreserveAspectFit
            source: "qrc:/assets/icons/face-frame.png"
            opacity: 0.95
            z: 2
        }

        Label {
            text: cam.status === Camera.ActiveStatus ? "Vui lòng đưa mặt vào khung" : "Đang mở camera..."
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.bottom: parent.bottom
            anchors.bottomMargin: 12
            font.bold: true
            color: "#222"
            z: 3
        }
    }

    // ====== phím tắt test ======
    focus: true
    Keys.onReleased: (ev) => {
        if (ev.key === Qt.Key_R) recognizeOnce()
        if (ev.key === Qt.Key_S) dlgSuccess.openWith("Demo User", "Employee", "Hi 👋")
        if (ev.key === Qt.Key_F) dlgFailed.openWith("Unknown", "Employee", "Please try again")
    }

    // Deactivate camera when page is not visible to free device for other pages
    onVisibleChanged: {
        if (typeof cam !== 'undefined') {
            cam.active = visible
        }
    }
}
