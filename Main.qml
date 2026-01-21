/*
* Copyright © 2026  Kynetics, Inc.
*
* SPDX-License-Identifier: GPL-2.0-or-later
*/
import QtQuick
import QtQuick.VirtualKeyboard
import QMLTermWidget
import QtQuick.Controls

Window {
    id: window
    width: 1280
    height: 800
    visible: true
    visibility: Window.Windowed
    title: qsTr("Terminal")

    readonly property int appRotation: {
        var args = Qt.application.arguments

        // Use the value from CMake/C++ as the default
        var defaultRotation = buildTimeRotation

        for (var i = 0; i < args.length; i++) {
            if ((args[i] === "-r" || args[i] === "--rotation") && i + 1 < args.length) {
                var val = parseInt(args[i+1])
                return isNaN(val) ? defaultRotation : val
            }
        }
        return defaultRotation
    }

    Item {
        id: terminalContainer
        rotation: appRotation
        anchors.centerIn: parent

        width: appRotation === 90 ? parent.height : parent.width
        height: appRotation === 90 ? parent.width: parent.height

        QMLTermWidget {
            id: terminal
            anchors.top: parent.top
            anchors.right: parent.right
            anchors.left: parent.left
            anchors.bottom: inputPanel.top
            focus: true
            font.family: "Monospace"
            font.pointSize: 12
            colorScheme: "cool-retro-term"
            session: QMLTermSession {
                id: mainsession
                initialWorkingDirectory: "$HOME"
                onMatchFound: {
                    console.log("found at: %1 %2 %3 %4".arg(startColumn).arg(
                                    startLine).arg(endColumn).arg(endLine))
                }
                onNoMatchFound: {
                    console.log("not found")
                }
                onFinished: {
                    console.log("Terminal session finished. Closing application...")
                    Qt.quit()
                }
            }
            Component.onCompleted: {
                mainsession.startShellProgram()
                terminal.forceActiveFocus()
            }

            QMLTermScrollbar {
                terminal: terminal
                width: 20
                Rectangle {
                    opacity: 0.4
                    anchors.margins: 5
                    radius: width * 0.5
                    anchors.fill: parent
                }
            }

            MouseArea {
                anchors.fill: parent
                onClicked: {
                    terminal.forceActiveFocus()

                    if (Qt.inputMethod.visible) {
                        Qt.inputMethod.hide()
                    } else {
                        Qt.inputMethod.show()
                    }
                }
            }
        }

        RotateableVirtualKeyboard {
            id: inputPanel
        }
    }
}
