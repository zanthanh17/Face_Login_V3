import QtQuick 2.15
import QtQuick.Window 2.15
import QtQuick.Controls 2.15
import QtQuick.Layouts 1.15

Window {
    id: root
    width: 360
    height: 640
    visible: true
    color: "#f4e8e8" // light beige background as in mock
    title: qsTr("Facelog")

    // Simple page stack: login -> settings -> setting_admin
    StackView {
        id: stack
        anchors.fill: parent
        initialItem: loginComponent
    }

    Component {
        id: loginComponent
        Item {
            anchors.fill: parent
            Loader {
                id: loginLoader
                anchors.fill: parent
                source: "qrc:/login.qml"
                onLoaded: {
                    if (loginLoader.item && loginLoader.item.openSettingsRequested) {
                        loginLoader.item.openSettingsRequested.connect(function() {
                            stack.push(settingsComponent)
                        })
                    }
                }
            }
        }
    }

    Component {
        id: settingsComponent
        Item {
            anchors.fill: parent
            Loader {
                id: settingsLoader
                anchors.fill: parent
                source: "qrc:/setting.qml"
                onLoaded: {
                    if (settingsLoader.item) {
                        settingsLoader.item.backRequested.connect(function() {
                            stack.pop()
                        })
                        // Connect the new signal for password authentication
                        settingsLoader.item.passwordAuthenticated.connect(function() {
                            stack.push(settingAdminComponent)
                        })
                    }
                }
            }
        }
    }

    Component {
        id: settingAdminComponent
        Item {
            anchors.fill: parent
            Loader {
                id: settingAdminLoader
                anchors.fill: parent
                source: "qrc:/setting_admin.qml"
                onLoaded: {
                    if (settingAdminLoader.item) {
                        settingAdminLoader.item.backRequested.connect(function() {
                            stack.pop()
                        })
                    }
                }
            }
        }
    }
}
