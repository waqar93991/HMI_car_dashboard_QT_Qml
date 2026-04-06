import QtQuick

Window {
    width: 1600
    height: 1200
    visible: true
    title: qsTr("Hello World")
    color: "black"

    Backgroud_image
    {
        id:backGRoundImage
        anchors.centerIn: parent
    }
    Rectangle18
    {
        id:allBackgroungsBase
       // anchors.top: parent.top
        anchors.left: parent.left
        anchors.topMargin: 236
        anchors.leftMargin: 54
    }
    Topnavigation
    {

        id:topNavigation
        anchors.top: parent.top
        anchors.left: parent.left
        anchors.topMargin: 315
        anchors.leftMargin: 331

    }
    Map{

    }
    CarMovement{

    }
    Destination{}
    Directions{}
    TimeDate{
        anchors.top: parent.top
        anchors.left: parent.left
        anchors.topMargin: 315
        anchors.leftMargin: 331


    }
    CenterImage{}
    WeatherDisplay {
        anchors.top: parent.top
        anchors.left: parent.left
        anchors.topMargin: 340
        anchors.leftMargin: 1300
    }







    /*Navicons
    {
        id :navIcons
        anchors.top: parent.top
        anchors.left: parent.left
        anchors.topMargin: 350
        anchors.leftMargin: 703

    }*/










}
