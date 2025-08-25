import QtQuick 2.15
import QtQuick.Controls 2.15

Item
{
    id:it1
    property real   btn_width: 312
    property real   btn_height: 70
    property real   btn_radius: 10
    property color  btn_color: "#888888"
    property string txt_clr: "white"
    property string font_family: "calibri"
    property real   font_size: 25
    property color  selected_btn_color: "red"
    property color  liveDiag_rect_color:"grey"
    property color  liveDiag_selec_color: "transparent"

    Rectangle
    {
        id:main_rect
        x:210
        y:45
        width:1310
        height:740
        radius: 10
        color: liveDiag_rect_color

        Loader
        {
            id: loader
        }

        Row
        {
            spacing:20
            anchors.top: parent.top
            anchors.topMargin: 10

            Rectangle
            {
                width:btn_width
                height:btn_height
                id:pneumatics
                radius:btn_radius
                color:btn_color

                Text
                {
                    text: "Pneumatics"
                    color: txt_clr
                    font.family:font_family
                    font.pixelSize: font_size
                    anchors.centerIn: parent
                    font.bold: true
                }

                MouseArea
                {
                    anchors.fill: parent
                    onClicked:
                    {
//                        var popupcomponent = Qt.createComponent("qrc:/Pneumatics.qml");
//                        loader.sourceComponent = popupcomponent;

                        pneumatics.color = selected_btn_color
                        electronics.color = btn_color
                        firmWare.color = btn_color
                        systemLogs.color = btn_color
                        main_rect.color = liveDiag_selec_color
                    }
                }
            }

            Rectangle
            {
                width:btn_width
                height:btn_height
                id:electronics
                radius:btn_radius
                color:btn_color

                Text
                {
                    text: "Electronics"
                    color: txt_clr
                    font.family:font_family
                    font.pixelSize: font_size
                    anchors.centerIn: parent
                    font.bold: true
                }

                MouseArea
                {
                    anchors.fill: parent
                    onClicked:
                    {
                        pneumatics.color=btn_color
                        electronics.color =selected_btn_color
                        firmWare.color = btn_color
                        systemLogs.color = btn_color

                        main_rect.color=liveDiag_selec_color
                    }
                }
            }

            Rectangle
            {
                width:btn_width
                height:btn_height
                id:firmWare
                radius:btn_radius
                color:btn_color

                Text
                {
                    text: "FirmWare"
                    color: txt_clr
                    font.family:font_family
                    font.pixelSize: font_size
                    anchors.centerIn: parent
                    font.bold: true
                }

                MouseArea
                {
                    anchors.fill:parent
                    onClicked:
                    {
                        pneumatics.color=btn_color
                        electronics.color =btn_color
                        firmWare.color = selected_btn_color
                        systemLogs.color = btn_color
                        main_rect.color=liveDiag_selec_color
                    }
                }
            }

            Rectangle
            {
                width: btn_width
                height:btn_height
                id:systemLogs
                radius:btn_radius
                color: btn_color
                Text
                {
                    text:"System Logs"
                    color:txt_clr
                    font.family: font_family
                    font.pixelSize: font_size
                    anchors.centerIn: parent
                    font.bold: true
                }
                MouseArea{
                    anchors.fill: parent
                    onClicked:
                    {
                        var popupcomponent = Qt.createComponent("qrc:/SystemLogs.qml");
                        loader.sourceComponent = popupcomponent;

                        systemLogs.color= selected_btn_color
                        pneumatics.color=btn_color
                        electronics.color =btn_color
                        firmWare.color =btn_color

                        main_rect.color=liveDiag_selec_color

                    }
                }
            }

        }
    }
}
