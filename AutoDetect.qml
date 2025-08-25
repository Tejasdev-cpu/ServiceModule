import QtQuick 2.15
import QtQuick.Window 2.15
import QtQuick.Controls 2.2
import Data 1.0
import Pneumatics 1.0

Rectangle
{
    id: rect_root
    visible: true
    width: 1920
    height: 1080
    color: rect_main_color


    signal startTestClicked()


    property string font_family: "calibri"
    property real font_size: 25
    property string rect_main_color: "#010919"

    property bool   isSelfStartTest: true
    property string startCommandValue :""
    property int    startCondition:0
    property string rect_body_color:"#1A2230"

    property real rect_control_btn_height:50
    property real rect_control_btn_width:225
    property int   pcba_txt_size: 15
    property color pcba_txt_color: "white"
    property real   font_pixel_size: 19

    property bool inStartMenuClicked: false


    property bool isMenu_O2Clicked: false
    property bool isMenu_ScreensClicked: false
    property bool isMenu_UserviewClicked: false
    property bool isMenu_ToolsClicked: false
    property bool isMenu_SettingsClicked: false
    property bool isMenu_StartClicked:false
    property int  selectedScreenNo:1

    property string onClicked_MenuColor:rect_body_color
    property string menuListColor:"#2F4164"

    Data{
        id:data
    }

    PneumaticsLog
    {
        id: objPnumatics
    }
    function updateStartFunction()
    {
        console.log("start clicked");


        switch(startCondition)
        {
        case 1:
            startCommandValue="start"
            break;
        default:
            startCommandValue="Pause"
            break;

        }
        // _portcomm.ProcessCommand("Start");
        intimateMiddlewareRegardsControlPocket();
    }

    function intimateMiddlewareRegardsControlPocket()
    {
        data.sendDatatoUsb(startCommandValue);
        // _portcomm.ProcessCommand("Start");
    }





    Component.onCompleted:
    {
        // data.procedurelist()
        console.log("Component.onCompleted:");
        objPnumatics.get_pneumatics_health();



    }


    Component.onDestruction:
    {
        console.log("onDestruction ----> Autodetect")
        rect_root.visible = false
    }

    Rectangle
    {
        id:autoroot
        // anchors.left: parent.left
        // anchors.margins:200
        // anchors.top:parent.top
        // anchors.topMargin: 45
        anchors.centerIn: parent
        width:1310
        height:740
        radius: 10
        color: rect_body_color

//         Row
//         {
//             spacing:30
//             anchors.top:parent.top
//             anchors.topMargin: 20
//             anchors.left:parent.left
//             anchors.margins:30

//         Rectangle
//         {
//             width: autoDetect_rect_width
//             height:autoDetect_rect_height
//             color:"black"
//             radius: 50
//             Text
//             {
//                 text:"StartTest"
//                 anchors.centerIn: parent
//                 color:"white"
//                 font.family: font_family
//                 font.pixelSize:font_size
//             }

//             MouseArea
//             {
//                 anchors.fill: parent
//                 onClicked:
//                 {
//                     loadNeumatics();
// //                    autoroot.visible=false
// //                    var popupcomponent = Qt.createComponent("qrc:/Pneumatics.qml");
// //                    loader.sourceComponent = popupcomponent;

//                 }
//             }
//         }

//         Rectangle
//         {
//             width: autoDetect_rect_width
//             height:autoDetect_rect_height
//             color:"black"
//             radius: 50
//             Text
//             {
//                 text:"Change Settings"
//                 anchors.centerIn: parent
//                 color:"white"
//                 font.family: font_family
//                 font.pixelSize:font_size
//             }

//             MouseArea
//             {
//                 anchors.fill: parent
//                 onClicked:
//                 {

//                 }
//             }
//         }
//     }

        Row{
            spacing: 10
            anchors.centerIn: parent
             Rectangle{
                id:startButton
                height:rect_control_btn_height
                width:rect_control_btn_width
                radius:4
                visible:startCondition==0?true:false;
                color:rect_main_color
                border.color:pcba_txt_color
                property bool isStartEnabled: true
                Text {
                    id: start_text
                    text: qsTr("Start")
                    color:pcba_txt_color
                    font.family: font_family
                    font.pixelSize: font_pixel_size
                    anchors.centerIn: parent
                }


                MouseArea
                {
                    anchors.fill: parent
                    enabled: startButton.isStartEnabled
                    onClicked:
                    {
                        x = 0;
                        // isPlotting = true;
                        startButton.isStartEnabled = false;
                        startCondition=1;
                        updateStartFunction();

                        console.log("assignSeriesbyType gui");
                        // var popupcomponent = Qt.createComponent("qrc:/Pneumatics.qml");
                        // loader.sourceComponent = popupcomponent;
                        // loader.source = "qrc:/Pneumatics.qml"
                        startTestClicked()
                    }
                }
            }
            Rectangle {
                id: resume_rect
                height:rect_control_btn_height
                width:rect_control_btn_width
                color:rect_main_color
                border.color:pcba_txt_color
                radius: 4
                visible: startCondition==2?true:false;
                Text {
                    id: resume_text
                    text: qsTr("Resume")
                    color: pcba_txt_color
                    font.family: font_family
                    font.pixelSize: font_pixel_size
                    anchors.centerIn: parent

                }
                MouseArea
                {
                    anchors.fill: parent
                    onClicked:
                    {
                        if(inStartMenuClicked)
                        {
                            inStartMenuClicked=false;
                            startCondition=1;
                            updateStartFunction();
                        }
                        else
                        {
                            inStartMenuClicked=true;
                            isMenu_O2Clicked=false;
                            isMenu_ScreensClicked=false;
                            isMenu_UserviewClicked=false;
                            isMenu_ToolsClicked=false;
                            isMenu_SettingsClicked=false;
                        }
                    }
                }
            }
            Rectangle {
                id: pause_rect
                height:rect_control_btn_height
                width:rect_control_btn_width
                color:rect_main_color
                border.color:pcba_txt_color
                radius: 4
                visible: startCondition==1?true:false;
                Text {
                    id: pause_text
                    text: qsTr("Pause")
                    color: pcba_txt_color
                    font.family: font_family
                    font.pixelSize: font_pixel_size
                    anchors.centerIn: parent
                }
                MouseArea
                {
                    anchors.fill: parent
                    onClicked:
                    {
                        if(inStartMenuClicked)
                        {
                            inStartMenuClicked=false;
                            startCondition=2;
                            updateStartFunction();
                        }
                        else
                        {
                            inStartMenuClicked=true;
                            isMenu_O2Clicked=false;
                            isMenu_ScreensClicked=false;
                            isMenu_UserviewClicked=false;
                            isMenu_ToolsClicked=false;
                            isMenu_SettingsClicked=false;
                        }
                    }
                }
            }
            Rectangle {
                id: stop_rect
                height:rect_control_btn_height
                width:rect_control_btn_width
                color:rect_main_color
                border.color:pcba_txt_color
                radius: 4
                visible: startCondition!=0?(inStartMenuClicked==true?true:false):false
                Text {
                    id: stop_text
                    text: qsTr("Stop")
                    color: pcba_txt_color
                    font.family: font_family
                    font.pixelSize: font_pixel_size
                    anchors.centerIn: parent
                }
                MouseArea
                {
                    anchors.fill: parent
                    onClicked:
                    {

                        if(inStartMenuClicked)
                        {
                            inStartMenuClicked=false;
                            startCondition=0;
                            updateStartFunction();
                        }
                    }
                }
            }

        }
    }


}
