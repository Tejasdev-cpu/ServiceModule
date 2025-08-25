import QtQuick 2.15
import QtQuick.Controls 2.5
import Pneumatics 1.0


Item{
    width:1910
    height:1060
    property string font_family: "calibri"
    property string statusText_text : "status"

    Component.onCompleted: 
	{
        command_popup.visible=true
        console.log(statusText_text);
    }
	
    PneumaticsLog 
	{
        id:objPnumatics
    }
    
	Popup
	{
        id:command_popup
        x:450
        y:300
        width: 500
        height: 100
        visible: false
        background: Rectangle{
            color:"grey"
            opacity:0.8
        }
        Button{
            width:100
            height:20
            text: "send Command"
            font.pointSize:7
            font.family: font_family
            anchors.top:parent.top
            anchors.topMargin: 60
            anchors.horizontalCenter: parent.horizontalCenter
            background: Rectangle{
                color:"grey"
            }
            onClicked: {
                objPnumatics.checkHealth(1);
                command_popup.close();
            }
            TextField{
                id:statusText
                text: statusText_text
                color: "green"
                width: 200
                height:40
                anchors.bottom:parent.bottom
                anchors.bottomMargin: 30
                anchors.horizontalCenter: parent.horizontalCenter

            }
        }
    }
}
