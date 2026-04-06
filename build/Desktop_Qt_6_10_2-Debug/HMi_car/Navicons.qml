import QtQuick

Item {
    width: 294
    height: 30
    Image {
        width: 28
        height: 28
        id: epManu
        source: "qrc:/images/ep_menu.png"


        anchors.top: parent.top
        anchors.left: parent.left
        anchors.topMargin: 5
        anchors.leftMargin: 5


    }
    Image {
        width: 22.17
        height: 24
        id: music
        source: "qrc:/images/music.png"



        anchors.top: parent.top
        anchors.left: parent.left
        anchors.topMargin:5
        anchors.leftMargin:98


    }
     Image {
        width: 23.33
        height: 23.33
        id: cal
         source: "qrc:/images/call.png"


        anchors.top: parent.top
        anchors.left: parent.left
        anchors.topMargin:5
        anchors.leftMargin:196


    }
    Image {
        width: 30
        height: 30
        id: setting
         source: "qrc:/images/setting.png"


        anchors.top: parent.top
        anchors.left: parent.left
        anchors.topMargin:5
        anchors.leftMargin:294


    }



}
