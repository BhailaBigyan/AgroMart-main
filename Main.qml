import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

Window {
    width: 900
    height: 600
    visible: true
    title: qsTr("AgroMart – Agricultural Management System")

    StackView {
        id: loader
        anchors.fill: parent
        initialItem: loginPage
    }

    Component {
        id: loginPage
        Rectangle {
            id: root
            anchors.fill: parent

            // Gradient background
            gradient: Gradient {
                orientation: Gradient.Horizontal
                GradientStop { position: 0.0; color: "#1A3D16" }
                GradientStop { position: 1.0; color: "#2D6B26" }
            }

            // Decorative circles
            Rectangle {
                width: 320; height: 320; radius: 160
                color: Qt.rgba(1,1,1,0.04)
                anchors { top: parent.top; left: parent.left; topMargin: -80; leftMargin: -80 }
            }
            Rectangle {
                width: 200; height: 200; radius: 100
                color: Qt.rgba(1,1,1,0.04)
                anchors { bottom: parent.bottom; right: parent.right; bottomMargin: -50; rightMargin: -50 }
            }

            // Login Card
            Rectangle {
                id: loginCard
                width: 420
                height: 540
                anchors.centerIn: parent
                radius: 24
                color: "white"

                layer.enabled: true

                ColumnLayout {
                    anchors.fill: parent
                    anchors.margins: 44
                    spacing: 14

                    // ── Branding ──────────────────────────────────────
                    ColumnLayout {
                        spacing: 4
                        Layout.alignment: Qt.AlignHCenter

                        // Logo icon (no absolute path)
                        Rectangle {
                            width: 64; height: 64; radius: 16
                            color: "#1A3D16"
                            Layout.alignment: Qt.AlignHCenter
                            Text {
                                anchors.centerIn: parent
                                text: "🌿"
                                font.pixelSize: 32
                            }
                        }

                        Text {
                            text: "AgroMart"
                            font.pixelSize: 30
                            font.bold: true
                            color: "#1A3D16"
                            Layout.alignment: Qt.AlignHCenter
                        }
                        Text {
                            text: "GROW YOUR BUSINESS"
                            font.pixelSize: 9
                            font.letterSpacing: 2
                            color: "#4CAF50"
                            Layout.alignment: Qt.AlignHCenter
                        }
                    }

                    Item { Layout.preferredHeight: 4 }

                    // ── Welcome ───────────────────────────────────────
                    Text {
                        text: "Welcome back! Please sign in."
                        font.pixelSize: 13
                        color: "#888"
                        Layout.alignment: Qt.AlignHCenter
                    }

                    // ── Username ──────────────────────────────────────
                    ColumnLayout {
                        Layout.fillWidth: true
                        spacing: 6
                        Text { text: "Username"; font.pixelSize: 12; font.bold: true; color: "#444" }
                        Rectangle {
                            Layout.fillWidth: true; height: 46; radius: 10
                            border.color: userField.activeFocus ? "#2D5A27" : "#DDD"; border.width: userField.activeFocus ? 2 : 1
                            color: "#FAFAFA"
                            TextField {
                                id: userField
                                anchors.fill: parent; leftPadding: 16; topPadding: 2
                                placeholderText: "Enter username"
                                background: null; font.pixelSize: 14
                                Keys.onReturnPressed: passField.forceActiveFocus()
                            }
                        }
                    }

                    // ── Password ──────────────────────────────────────
                    ColumnLayout {
                        Layout.fillWidth: true
                        spacing: 6
                        Text { text: "Password"; font.pixelSize: 12; font.bold: true; color: "#444" }
                        Rectangle {
                            Layout.fillWidth: true; height: 46; radius: 10
                            border.color: passField.activeFocus ? "#2D5A27" : "#DDD"; border.width: passField.activeFocus ? 2 : 1
                            color: "#FAFAFA"
                            TextField {
                                id: passField
                                anchors.fill: parent; leftPadding: 16; topPadding: 2
                                placeholderText: "Enter password"
                                echoMode: TextInput.Password
                                background: null; font.pixelSize: 14
                                Keys.onReturnPressed: doLogin()
                            }
                        }
                    }

                    // ── Error message ─────────────────────────────────
                    Rectangle {
                        Layout.fillWidth: true; height: 36; radius: 8
                        color: "#FFF0F0"; border.color: "#FFCDD2"
                        visible: statusMessage.visible
                        RowLayout {
                            anchors.fill: parent; anchors.leftMargin: 12; spacing: 8
                            Text { text: "⚠"; font.pixelSize: 14; color: "#C62828" }
                            Text {
                                id: statusMessage
                                text: "Incorrect username or password."
                                color: "#C62828"; font.pixelSize: 12
                                visible: false
                            }
                        }
                    }

                    // ── Sign In Button ────────────────────────────────
                    Rectangle {
                        Layout.fillWidth: true; height: 48; radius: 12
                        color: btnHover.containsMouse ? "#F57C00" : "#F2994A"
                        Behavior on color { ColorAnimation { duration: 120 } }

                        Text {
                            anchors.centerIn: parent
                            text: "Sign In to Dashboard"
                            font.bold: true; font.pixelSize: 15; color: "white"
                        }

                        MouseArea {
                            id: btnHover; anchors.fill: parent; hoverEnabled: true
                            onClicked: doLogin()
                            cursorShape: Qt.PointingHandCursor
                        }
                    }

                    // ── Default hint ──────────────────────────────────
                    Text {
                        text: "Default: admin / 1234  |  cashier / 1234"
                        font.pixelSize: 10; color: "#BBB"
                        Layout.alignment: Qt.AlignHCenter
                    }
                }
            }

            function doLogin() {
                var role = inventoryManager.loginUser(userField.text, passField.text)
                if (role === "Admin") {
                    statusMessage.visible = false
                    loader.push("Page2.qml", { "userRole": "salesman", "loggedInUser": userField.text })
                } else if (role === "Staff") {
                    statusMessage.visible = false
                    loader.push("Page2.qml", { "userRole": "customer", "loggedInUser": userField.text })
                } else {
                    statusMessage.visible = true
                }
            }
        }
    }
}
