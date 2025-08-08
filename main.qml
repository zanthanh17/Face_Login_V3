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
            Loader {
                id: settingAdminLoader
                anchors.fill: parent
                source: "qrc:/setting_admin.qml"
                onLoaded: {
                    if (settingAdminLoader.item) {
                        settingAdminLoader.item.backRequested.connect(function() {
                            stack.pop()
                        })
                        settingAdminLoader.item.editFaceRequested.connect(function() {
                            stack.push(editFaceComponent)
                        })
                    }
                }
            }
        }
    }

    Component {
        id: editFaceComponent
        Item {
            Loader {
                id: editFaceLoader
                anchors.fill: parent
                source: "qrc:/edit_face.qml"
                onLoaded: {
                    if (editFaceLoader.item) {
                        editFaceLoader.item.backRequested.connect(function() {
                            stack.pop()
                        })
                        editFaceLoader.item.userSelected.connect(function(user) {
                            stack.push(userInfoComponent, {"userData": user})
                        })
                    }
                }
            }
        }
    }

    Component {
        id: userInfoComponent
        Item {
            property var userData: null
            
            Loader {
                id: userInfoLoader
                anchors.fill: parent
                source: "qrc:/user_infor.qml"
                onLoaded: {
                    if (userInfoLoader.item) {
                        userInfoLoader.item.backRequested.connect(function() {
                            stack.pop()
                        })
                        // Pass user data to the component
                        if (userData) {
                            userInfoLoader.item.userData = userData
                        }
                    }
                }
            }
        }
    }
}
