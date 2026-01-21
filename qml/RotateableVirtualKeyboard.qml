/*
* Copyright © 2026  Kynetics, Inc.
*
* SPDX-License-Identifier: GPL-2.0-or-later
*/
import QtQuick
import QtQuick.VirtualKeyboard
import QtQuick.Controls

InputPanel {
    id: inputPanel
    z: 99

    property bool isRotated: Math.abs(this.rotation) % 180 !== 0
    property int animationDuration: 250

    state: isRotated ? active? "vertical": "vertical-inactive" : active? "horizontal" : "horizontal-inactive"

    states: [
        State {
            name: "horizontal"
            PropertyChanges {
                target: inputPanel
                rotation: 0
                width: parent.width

                x: 0
                y: active ? (parent.height - height) : parent.height
            }
        },
        State {
            name: "vertical"
            PropertyChanges {
                target: inputPanel
                rotation: 90
                width: parent.height

                transformOrigin: Item.TopLeft
                y: 0
                x: active ? inputPanel.height : 0
            }
        },
        State {
            name: "vertical-inactive"
            PropertyChanges {
                target: inputPanel
                rotation: 90
                width: parent.height

                transformOrigin: Item.TopLeft
                y: 0
                x: active ? inputPanel.height : 0
            }
        },
        State {
            name: "horizontal-inactive"
            PropertyChanges {
                target: inputPanel
                rotation: 0
                width: parent.width

                x: 0
                y: active ? (parent.height - height) : parent.height
            }
        }
    ]

    transitions: [
        Transition {
            from: "horizontal-inactive"
            to: "horizontal"
            reversible: true
            NumberAnimation {
                properties: "y"
                duration: animationDuration
                easing.type: Easing.InOutQuad
            }
        },
        Transition {
            from: "vertical-inactive"
            to: "vertical"
            reversible: true
            NumberAnimation {
                properties: "x"
                duration: animationDuration
                easing.type: Easing.InOutQuad
            }
        }
    ]
}
