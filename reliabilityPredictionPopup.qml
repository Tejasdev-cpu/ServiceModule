import QtQuick 2.15
import QtQuick.Window 2.15
import QtQuick.Controls 2.15

Popup {
    width:0
    height:0
    leftPadding:280
    topPadding: 450
    padding:0
    closePolicy: Popup.CloseOnEscape | Popup.CloseOnPressOutside

    Column{
        spacing:10
        padding:10
        width:260
        height:530
        anchors.fill:parent
        Repeater{
            model:[
                    { name:"System Information",icon:"qrc:/Images1/info.png"},
                    { name:"Repairing Services", icon:"qrc:/Images/repairing-service.png"}
            ]

            delegate:Rectangle{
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
                }

                Column{
                    anchors.centerIn: parent
                    spacing:10

                    Image{
                        source:modelData.icon
                        width:38
                        height:38
                        fillMode: Image.PreserveAspectFit
                        anchors.horizontalCenter:horizontalCenter
                    }

                    Text{
                        text:modelData.name
                        color:"#B2B9C6"
                        font.pixelSize: 23
                        font.styleName: "Rubik"

                    }

                }
            }
        }
    }
}
