import QtQuick 2.15

Item {
    id: root


    property string temperature: "--"
    property string condition: "Loading..."
    property string location: "Nuremberg"

    Rectangle {
       // anchors.fill: parent
       // color: "#000000"
      //  border.color: "#39FF14"
        //border.width: 2
        //radius: 8
    }

    Column {
        anchors.centerIn: parent
        spacing: 5

        Row {
            spacing: 10
            anchors.horizontalCenter: parent.horizontalCenter

            Text {
                text: temperature + " C"
                color: "#b8ff01"
                font.pixelSize: 28
              //  font.bold: true
            }

            Text {
                text: "|"
                color: "#b8ff01"
                font.pixelSize: 28
              //  font.bold: true
            }

            Text {
                text: condition.toUpperCase()
                color: "#b8ff01"
                font.pixelSize: 28
                //font.bold: true
            }
        }

        Text {
            text: location
            color: "#b8ff01"
            font.pixelSize: 12
            opacity: 0.7
            anchors.horizontalCenter: parent.horizontalCenter
        }
    }

    Timer {
        interval: 5000
        running: true
        repeat: true
        onTriggered: fetchWeather()
    }

    function fetchWeather() {
        var xhr = new XMLHttpRequest()

        var url = "https://api.open-meteo.com/v1/forecast?latitude=49.45&longitude=11.08&current_weather=true"

        xhr.open("GET", url)

        xhr.onreadystatechange = function () {
            if (xhr.readyState === XMLHttpRequest.DONE && xhr.status === 200) {
                var data = JSON.parse(xhr.responseText)

                temperature = data.current_weather.temperature.toString()

                var code = data.current_weather.weathercode

                if (code === 0) condition = "Clear"
                else if (code <= 3) condition = "Cloudy"
                else condition = "Rain"

                location = "Nuremberg, Germany"
            }
        }

        xhr.send()
    }

    Component.onCompleted: fetchWeather()
}
