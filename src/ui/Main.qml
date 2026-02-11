import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

Window {
    width: 400
    height: 600
    visible: true
    title: "WhatSon Messenger"

    ColumnLayout {
        anchors.fill: parent
        spacing: 0

        // Green Header
        Rectangle {
            Layout.fillWidth: true
            height: 60
            color: "#075E54" // WhatsApp Green
            Text {
                anchors.centerIn: parent
                text: "WhatSon"
                color: "white"
                font.bold: true
                font.pixelSize: 20
            }
        }

        // Message Area Placeholder
        Rectangle {
            Layout.fillWidth: true
            Layout.fillHeight: true
            color: "#ECE5DD" // WhatsApp Background

            Text {
                anchors.centerIn: parent
                text: "No messages yet"
                color: "grey"
            }
        }

        // Interaction Button
        Button {
            Layout.alignment: Qt.AlignHCenter
            Layout.bottomMargin: 20
            text: "Start WhatSon Core"
            onClicked: console.log("Core system starting...")
        }
    }
}
