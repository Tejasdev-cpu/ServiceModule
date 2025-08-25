import QtQuick 2.15
import QtQuick.Controls 2.4

Item
{
    id:system_info_screen
    property real sysInfo_width:400
    property real sysInfo_height:70
    property real sysInfo_radius:10
    property color sysInfo_color:"#888888"
    property color selec_sysInfo_color: "orange"
    property string txt_clr: "white"
    property string font_family: "calibri"
    property real font_size: 25

    Loader
    {
        id:loader
    }

    Component.onCompleted:
    {
        loader.source = ""
    }

    Row
    {
        spacing:20
        anchors.top:parent.top
        anchors.topMargin: 42
        anchors.left: parent.left
        anchors.margins: 200
        Rectangle{
            width:sysInfo_width
            height:sysInfo_height
            id:sys_Info
            color:sysInfo_color
            radius:sysInfo_radius

            Text{
                text:"System Info"
                color:txt_clr
                font.family:font_family
                font.pixelSize:font_size
                anchors.centerIn: parent
            }
            MouseArea{
                anchors.fill: parent
                onClicked: {
                    var popupcomponent = Qt.createComponent("qrc:/SystemInfo.qml");
                    loader.sourceComponent = popupcomponent;
                    sys_Info.color=selec_sysInfo_color
                    userManual.color=sysInfo_color
                }
            }
        }
        Rectangle
        {
            width:sysInfo_width
            height:sysInfo_height
            id:userManual
            color:sysInfo_color
            radius:sysInfo_radius

            Text
            {
                text:"UserManual"
                color:txt_clr
                font.family:font_family
                font.pixelSize:font_size
                anchors.centerIn: parent
            }

            MouseArea
            {
                anchors.fill: parent
                onClicked: {
                    var popupcomponent = Qt.createComponent("qrc:/UserManual.qml");
                    loader.sourceComponent = popupcomponent;

                    userManual.color=selec_sysInfo_color
                    sys_Info.color=sysInfo_color
                }
            }
        }
    }

}
