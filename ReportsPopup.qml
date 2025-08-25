import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Window 2.15

Popup{
    width:0
    height:0
    leftPadding: 280
    topPadding: 460
    closePolicy: Popup.CloseOnEscape | Popup.CloseOnPressOutside


    Loader{
        id:loadPage
        anchors.fill:parent
    }

    Rectangle{
        width:260
        height:170
        color: pressed ? "#3EB489" : (hovered ? "#3eb489" : "#1A2230")
        border.color: (hovered || pressed) ? "white" : "transparent"
        radius: 10

        property bool hovered: false
        property bool pressed: false

        MouseArea {
            anchors.fill: parent
            hoverEnabled: true
            onEntered: parent.hovered = true
            onExited: parent.hovered = false
            onPressed: parent.pressed = true
            onReleased: parent.pressed = false
            onClicked:{
                loadPage.source="qrc:/Reports.qml"
            }
        }

        Column{
            anchors.centerIn: parent
            spacing:10

            Image{
                source:"qrc:/Images/logout.png"
                width:38
                height:38
                anchors.horizontalCenter: horizontalCenter
            }

            Text{
                text:"Logs"
                color:"#B2B9C6"
                font.pixelSize: 23
                font.styleName: "Rubik"
            }

        }
    }
}
