import QtQuick 2.15

Item {
    property var now: new Date()

    Column {
        //anchors.centerIn: parent
        spacing: 5

        Text {
            text: Qt.formatTime(now, "hh:mm AP")
            color: "#b8ff01"
            //font.family: "Times New Roman"
            font.pixelSize: 40
            //font.bold: true
            // slight glow effect
           // style: Text.Outline
           // styleColor: "#0a3"
        }

        Text {
            text: Qt.formatDate(now, "dd MMMM").toUpperCase()
            color: "white"
            font.pixelSize: 16
        }
    }

    Timer {
        interval: 1000
        running: true
        repeat: true
        onTriggered: now = new Date()
    }
}
