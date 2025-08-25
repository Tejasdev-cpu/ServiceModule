import QtQuick 2.15
import QtQuick.Window 2.15
import DatabaseManager 1.0
import SettingData 1.0;

Item
{
    property var str
    property int btnIncr_i: 0
    property string txt_color: "#E6E3E3"

    Settings
    {
        id:objSettings
    }

    Rectangle
    {
        id:rect1
        anchors.left: parent.left
        anchors.margins: 200
        anchors.top:parent.top
        anchors.topMargin: 125
        width:1910
        height:910
        radius: 10
        color: "grey"

        Row
        {
                y:30
                spacing: 10
                Column
                {
                    id: firstColumn
                    spacing: 10
                }

                Column
                {
                    id: secondColumn
                    spacing: 10
                }
            }
        }


        Component.onCompleted:
        {
            var qSystemMap = objSettings.getSystemInfo();

            for( var prop in qSystemMap )
            {
                console.log("Object item:", prop, "=", qSystemMap[prop])
                btnIncr_i++;
                var button = Qt.createQmlObject(`import QtQuick.Controls 2.0
                                                import QtQuick 2.15
                                                Button{id:btn1
                                                height:40
                                                width:400
                                                background:Rectangle{
                                                color:"grey"
                                                border.color:"grey"
                                                Text{
                                                text:"${prop}"
                                                color: txt_color
                                                font.pixelSize: 20
                                                font.family: "Calibri"
                                                anchors.verticalCenter: parent.verticalCenter
                                                anchors.left: parent.left
                                                anchors.fill: parent
                                                anchors.leftMargin: 10
                                                anchors.topMargin: 10
                                                }
                                                }
                                                }`, rect1, "dynamicSnippet") as Button;
                var column = firstColumn
                column.children.push(button);

                var Secbutton = Qt.createQmlObject(`import QtQuick.Controls 2.0
                                                import QtQuick 2.15
                                                Button{id:btn1
                                                height:40
                                                width:500
                                                background:Rectangle{
                                                color:"grey"
                                                border.color:"grey"
                                                Text{
                                                text:"${qSystemMap[prop]}"
                                                color: txt_color
                                                font.pixelSize: 20
                                                font.family: "Calibri"
                                                anchors.verticalCenter: parent.verticalCenter
                                                anchors.left: parent.left
                                                anchors.fill: parent
                                                anchors.leftMargin: 10
                                                anchors.topMargin: 10
                                                }
                                                }
                                                }`, rect1, "dynamicSnippet") as Button;
                column = secondColumn
                column.children.push(Secbutton);
            }
            }
        }







