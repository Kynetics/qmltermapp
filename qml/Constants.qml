/*
* Copyright © 2026  Kynetics, Inc.
*
* SPDX-License-Identifier: GPL-2.0-or-later
*/
import QtQuick
import QtQuick.Studio.Application

QtObject {
    readonly property int width: 1280
    readonly property int height: 800

    property string relativeFontDirectory: "fonts"

    /* Edit this comment to add your custom font */
    readonly property font font: Qt.font({
         family: Qt.application.font.family,
         pixelSize: Qt.application.font.pixelSize
    })
    readonly property font largeFont: Qt.font({
      family: Qt.application.font.family,
      pixelSize: Qt.application.font.pixelSize * 1.6
    })

    readonly property int appRotation: {
        var args = Qt.application.arguments
        var defaultRotation = 90

        for (var i = 0; i < args.length; i++) {
            if ((args[i] === "-r" || args[i] === "--rotation") && i + 1 < args.length) {
                var val = parseInt(args[i+1])
                return isNaN(val) ? defaultRotation : val
            }
        }
        return defaultRotation
    }

    readonly property bool fullscreen: false
}
