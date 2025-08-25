import QtQuick 2.15

Item
{
    property real   comp_rect_width: 250
    property real   comp_rect_height: 58
    property real   comp_rect_radius: 10
    property real   comp2_rect_height: 60
    property string comp_rect_color: "#1e287d"
    property string comp_rect_border_color: "gray"
    property string txt_clr: "white"
    property string font_family: "calibri"
    property real   font_size: 25
    property color  rect_color: "grey"
    property color  mute_color: "orange"
    property real   sysInfo_width:400
    property real   sysInfo_height:70
    property real   sysInfo_radius:10
    property color  sysInfo_color:"#888888"
    property color  selec_sysInfo_color: "orange"

    Row
    {
        x : 225
        y : 45
        spacing : 20

        Rectangle
        {
            id:_sysLog
            width:comp_rect_width
            height:comp2_rect_height
            radius:comp_rect_radius
            color:comp_rect_color
            border.color:comp_rect_border_color

            Text
            {
                text: "Events"
                color: txt_clr
                font.family:font_family
                font.pixelSize: font_size
                anchors.centerIn: parent
            }

            MouseArea
            {
                anchors.fill: parent
                onClicked:
                {
                }
            }
        }

        Rectangle
        {
            id:_eventLog
            width:comp_rect_width
            height:comp2_rect_height
            radius:comp_rect_radius
            color: comp_rect_color
            border.color:comp_rect_border_color

            Text
            {
                text: "Self Test"
                color: txt_clr
                font.family: font_family
                font.pixelSize: font_size
                anchors.centerIn: parent
            }

            MouseArea
            {
                anchors.fill: parent
                onClicked:
                {
                }
            }
        }

        Rectangle
        {
            id:_bomReport
            width: comp_rect_width
            height: comp2_rect_height
            radius: comp_rect_radius
            color: comp_rect_color
            border.color: comp_rect_border_color

            Text
            {
                text: "BOM"
                color: txt_clr
                font.family:font_family
                font.pixelSize: font_size
                anchors.centerIn: parent
            }

            MouseArea
            {
                anchors.fill: parent
                onClicked:
                {
                    console.log("Clicke Reports !")
                }
            }
        }

        Rectangle
        {
            id:_relDataReport
            width: comp_rect_width
            height: comp2_rect_height
            radius: comp_rect_radius
            color: comp_rect_color
            border.color: comp_rect_border_color

            Text
            {
                text: "Reliability Data"
                color: txt_clr
                font.family:font_family
                font.pixelSize: font_size
                anchors.centerIn: parent
            }

            MouseArea
            {
                anchors.fill: parent
                onClicked:
                {
                    console.log("Clicked Report !")
                }
            }
        }
    }
}
