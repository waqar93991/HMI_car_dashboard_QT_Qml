import QtQuick


Item {
    id:nvBar
    width: 1004.5
    height: 64


    Image {
        width: 44
        height: 44

        id: entypoHome
        source: "qrc:/images/entypo_home.png"
       // anchors.centerIn: parent
        anchors.top: parent.top
        anchors.left: parent.left
        anchors.topMargin: 22
        anchors.leftMargin: 300
    }
    Navicons
    {
        anchors.top: parent.top
        anchors.left: parent.left
        anchors.topMargin: 32
        anchors.leftMargin: 385
    }
}

