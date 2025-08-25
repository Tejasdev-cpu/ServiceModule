import QtQuick 2.15
import QtQuick.Shapes 1.15
import QtQuick.Controls 2.4
import Pneumatics 1.0
import DatabaseManager 1.0
import Data 1.0

Popup{
    height:890
    width:1580
    leftMargin: 320
    topMargin: 100
    padding:0


    property bool   isSelfStartTest: true
    property string startCommandValue :""
    property int    startCondition:0

    property bool started: false
    property string rect_Color_pr_pv_sv:"#344158"
    property string font_family: "Rubik"


    property int flowLineWidth:2
    property int flowLineHeight:2
    property string txt_clr: "#4169e1"
    property color flowLine_clr:"#273654" //"grey"
    property color subblock_clr: "#010919"   //"#2A3A50"
    //property string font_family: "calibri"
    property real font_size: 15
    property real font_p1Size: 9
    property real font_PointSize: 10
    property color font_color: "yellowGreen"
    property color pLine_color: "yellowGreen"
    property color font_color2: "black"
    property color animation_clr:"#00ced1"
    property color comp_clr: "#273654"   //"grey""#4169e1"
    property color error_clr2: "red"
    property color clean_clr2:"green"
    property string err_msg: "health Status"
    property string id_name: "sv1"
    property int   pcba_txt_size: 15
    property color pcba_txt_color: "#B2B9C6"
    property color pr1_strokeclr:data.pr1OutOfRange ? "red" : "green"
    property color pr2_strokeclr:data.pr2OutOfRange ? "red" : "green"
    property color pr3_strokeclr:data.pr3OutOfRange ? "red" : "green"
    property color ppr_strokeclr:data.pprOutOfRange ? "red" : "green"
    property color co2s_strokeclr:data.co2sOutOfRange ? "red" : "green"
    property color o2s_strokeclr:data.o2sOutOfRange ? "red" : "green"
    property real bottom_margin:5
    property real arrow_width:32
    property real arrow_height:48
    property string selfTest_borderColor:"#303C51"
    property real  selfTest_radius:8
    property color  btn_color: "#888888"

    property int selfstartstage: 0

    property int ispressure1enabled: 0
    property int isselftest: 1
    property int isbatteryEnabled: 0
    property int isclosetubeenabled: 0
    property int ispressure2enabled: 0
    property int isflowsensorenabled: 0
    property int isgasanalyserenabled: 0
    property int isbeepenabled: 0
    property int iscalibrationenabled: 0
    property int isconnectlungenabled: 0
    property int isleaktestenabled: 0
    property int isselftestcompletedenabled: 0
    property int isopentubeenabled: 0

    property string isps1_enaled:"0"
    property string isps2_enaled:"0"
    property string isps3_enaled:"0"
    property string isps4_enaled:"0"

    property string isPS2_ps1_enaled:"0"
    property string isPS2_ps2_enaled:"0"
    property string isPS2_ps3_enaled:"0"
    property string isPS2_ps4_enaled:"0"
    property string isPS2_ps5_enaled:"0"
    property string isPS2_ps6_enaled:"0"
    property string isPS2_ps7_enaled:"0"
    property string isPS2_ps8_enaled:"0"

    property string isFlowSensor_enable:"0"

    property string isGasAnayser1:"0"
    property string isGasAnayser2:"0"
    property string isGasAnayser3:"0"

    property string isCalibration_enable: "0"
    property string isLeaktest_enable:"0"
    property int timer_count_default_set:1
    property int timer_count:timer_count_default_set
    property int timer_count_forAccept:timer_count_default_set
    property string write_linecmd:""
    property real  selfTest_height:75
    property real  selfTest_width:120
    property string selfTest_color:"#18202E"
    // property string  txt_color: "#B2B8C2"
    property real selfScreenHeight: 600
    property real selfScreenWidth: 900
    property real font_size_selftest: 30
    property real selfTest_btn_width:210
    property real selfTest_btn_height:60

    property bool startCountoAccept:false;
    property bool startCountoFailed:false;
    property  int noPressureSensorsActive_1:0
    property  int noPressureSensorsActive_2:0
    property bool waitingForFirwareUpdate:false
    property string  status_text:"";
    property int self_view_rect_height: 50

    property int noGasAnalyserActive:0

    property string  callibration_working: ""
    property string  callibration_not_working: ""
    property int battery1_per:0
    property int battery2_per:0
    property string  mainpowermessage: ""
    property string ch_mainpower_message : ""
    property string ch_batter1charging_message : ""
    property string ch_batter2charging_message : ""
    property string battery1_errormessage: ""
    property string battery2_errormessage:""
    property string battery_less_20: ""
    property string morethan255percentage1;
    property string  morethan255percentage2;


    property string battery1_tooltip_message: ""
    property string battery2_tooltip_message: ""

    //*************************************************************************************************************//

    property string rect_main_color:"#1A2230"       // "#010919"
    property string patient_name: "Test Patient"
    property real patient_age: 54
    property real patient_weight: 90.0
    property string patient_mode: ""

    property int complete_rectWidth:72
    property int y_calculation : 1208
    property int topRow_rectWidth:y_calculation/4
    property int topRow_rectHeight:45

    property string pressure_color:"#CC6633"
    property string flow_color:"#429B23"
    property string volume_color:"#2F77AB"
    property string o2_color:"#863E98"
    property string co2_color:"#CFCFCF"
    property string rect_body_color:"#1A2230"
    property string border_color:"#303C51"
    property string txt_color: "#B2B8C2"
    property real   font_pixel_size: 19
    // property string onClicked_Menucolor_Mint:"#3eb489"

    property real rect_control_btn_height:60
    property real rect_control_btn_width:100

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


Rectangle
{
    id:pneumatic
    width: parent.width
    height: parent.height
    anchors.fill:parent
    color: rect_main_color
    signal startTestClicked()

    function showProductPopup(productName, anchorItem) {
        const rows = DataBase.loadAllRows();
        const match = rows.find(r => r.prod_name === productName);

        if (!match) {
            productPopup.visible = false;
            return;
        }

        for (let i = productDetailsColumn.children.length - 1; i >= 0; i--) {
            let child = productDetailsColumn.children[i];
            if (child) child.destroy();
        }

        function addDetail(label, value) {
            Qt.createQmlObject(`
                import QtQuick 2.15;
                Text {
                    text: "${label}: ${value}";
                    color:"#f8fafc" ;
                    font.pixelSize: 14;
                }
            `, productDetailsColumn);
        }

        addDetail("Product Name  ", match.prod_name);
        addDetail("Part No            ", match.Part_no);
        addDetail("Description      ", match.Part_description);
        addDetail("Status              ", match.Active_or_obsolete);
        addDetail("Manufacturer   ", match.Manufacturer);
        addDetail("Mfg Date         ", match.mfg_date);
        addDetail("Expiry Date     ", match.expiry_date);
        addDetail("Warranty         ", match.warranty);
        addDetail("Unit Cost         ", match.Unit_cost);

        Qt.callLater(function () {
            const gap = 8;
            const localX = anchorItem.width + gap;
            const localY = (anchorItem.height / 2) - (productPopup.implicitHeight / 2);

            const globalPos = anchorItem.mapToItem(null, localX, localY);

            productPopup.x = globalPos.x;
            productPopup.y = globalPos.y;
            productPopup.visible = true;
        });
    }


    Item
    {
        id: animationContainer
    }

    PneumaticsLog
    {
        id: objPnumatics
    }
    Data{
        id:data
    }

    function loadStatusPopup(xpos,ypos)
    {
        console.log(xpos)
        var newObject = Qt.createQmlObject(`
                                           import QtQuick 2.15
                                           Rectangle {
                                           color: "grey"
                                           width: 300
                                           height: 50
                                           x:${xpos}+40;y:${ypos}+40
                                           Text{
                                           id:statusText
                                           color: "black"
                                           width: 200
                                           height:40
                                           font.pixelSize: 20
                                           font.family: "Calibri"
                                           anchors.centerIn:parent
                                           text:"${err_msg}"
                                           }
                                           }
                                           `,
                                           pneumatic,
                                           "dynamicSnippet"
                                           );
        newObject.destroy();
    }
//was there old
    // function loadAnimation(module)
    // {
    //     if(module === "PR1")
    //     {
    //         pr1Animation.start();
    //         pr1TxtAnimation.start();
    //     }

    //     if(module === "PR2")
    //     {
    //         pr2Animation.start();
    //         pr2TxtAnimation.start();
    //     }

    //     if(module === "PR3")
    //     {
    //         pr3Animation.start();
    //         pr3TxtAnimation.start();
    //     }

    //     if(module === "SV1")
    //     {
    //         sv1Animation.start();
    //         sv1TxtAnimation.start();
    //     }

    //     if(module === "SV2")
    //     {
    //         sv2Animation.start();
    //         sv2TxtAnimation.start();
    //     }

    //     if(module === "SV3")
    //     {
    //         sv3Animation.start();
    //         sv3TxtAnimation.start();
    //     }
    // }
     function writedata(insputString)
        {
            if (insputString=="Accept")
            {
                // obj_serial.write("SPass\r")
                write_linecmd ="SPass\r";
            }
            else if(insputString=="Failure"){
                write_linecmd ="SFail\r";
            }
            else{
                write_linecmd ="SAbort\r";
            }

            timer_selfstart.running  = true
            timer_selfstart.start()
        }
        Timer{
            id:timer_selfstart
            running: false
            interval: 1000
            repeat: true
            onTriggered: {
                if (!pneumatic) return;
                timer_count--;
               // console.log("timer_count",timer_count)
                if(timer_count<=0)
                {
                    data.sendDatatoUsb(write_linecmd)
                    timer_count = timer_count_default_set;
                    timer_selfstart.stop()

                }
            }
        }

        Timer{
                id:timer_for_autoAccept
                running: false
                interval: 1000
                repeat: true
                onTriggered: {
                    timer_count_forAccept--;
                    if(timer_count_forAccept<=0)
                    {
                        timer_for_autoAccept.stop()
                        timer_count_forAccept=timer_count_default_set;
                        switch(selfstartstage)
                        {
                        case 0 :isselftest=2;
                            selfstartstage=1;
                            break;
                        case 1 :isbatteryEnabled=2;
                            selfstartstage=2;
                            break;
                        case 2 :
                            ispressure1enabled=startCountoAccept==true?2:3;
                            selfstartstage=3;
                            break;
                        case 3:isclosetubeenabled=2;
                            selfstartstage=4;
                            break;
                        case 4:ispressure2enabled=startCountoAccept==true?2:3;
                            selfstartstage=5;
                            break;
                        case 5:isopentubeenabled=2;
                            selfstartstage=6;
                            break;
                        case 6:
                            isflowsensorenabled=2;
                            selfstartstage=7;
                            break;
                        case 7:isbeepenabled=2;
                            selfstartstage=8;
                            break;
                        case 8:iscalibrationenabled=2;
                            selfstartstage=9;
                            break;
                        case 9:isconnectlungenabled=2;
                            selfstartstage=10;
                            break;
                        case 10:isLeaktest_enable=startCountoAccept==true?2:3;;
                            // isLeaktest_enable=2;
                            selfstartstage=11;
                            break;
                        case 11:isselftestcompletedenabled =1;
                            break;

                        }
                        if(startCountoAccept)
                        {
                            writedata("Accept")
                        }
                        else if(startCountoFailed)
                        {
                            writedata("Failure")
                        }
                        startCountoAccept=false;
                        startCountoFailed=false
                        changestage();

                    }
                }
            }

            function changestage()
            {
                switch(selfstartstage)
                {
                case 1 : isbatteryEnabled=1;
                    break;
                case 2 : ispressure1enabled=1;
                    break;
                case 3:isclosetubeenabled=1;
                    break;
                case 4:ispressure2enabled=1;
                    break;
                case 5:isopentubeenabled=1;
                    break;
                case 6:isflowsensorenabled =1;
                    break;
                case 7:isbeepenabled =1;
                    break;
                case 8:iscalibrationenabled =1;
                    break;
                case 9:isconnectlungenabled=1
                    break;
                case 10: isleaktestenabled = 1;
                    break;
                case 11:isselftestcompletedenabled =1;
                    break;

                }
                waitingForFirwareUpdate = true;
            }

//was there old
    // Connections {
    //     target: objPnumatics

    //     function onHealthStatusInfo(module, status, err) {
    //         console.log(module);
    //         console.log(status);
    //         console.log(err);
    //         err_msg = err
    //         if(0 === status){
    //             clean_clr2 = "green"
    //             animation_clr = "green"
    //         }
    //         else {
    //             clean_clr2 = "red"
    //             animation_clr = "red"
    //         }
    //         loadAnimation(module)

    //     }

    // }

    Component.onDestruction: {
        console.log("Cleaning up timers and dynamic objects");
        timer_selfstart.stop();
        timer_for_autoAccept.stop();
        // loader.source = "";

    }



    // property bool   isSelfStartTest: true
    // property string startCommandValue :""
    // property int    startCondition:0


    function updateStartFunction()
    {
        console.log("start clicked");

        switch(startCondition)
        {
        case 1:
            startCommandValue="start"
            started=true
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
        popup_selftest_view.open()
        // data.procedurelist()
        console.log("Component.onCompleted:");
        objPnumatics.get_pneumatics_health();
    }
    Item {
        id: overlay
        anchors.fill: parent

    }

    // property string rect_main_color:"#1A2230"       // "#010919"
    // property string patient_name: "Test Patient"
    // property real patient_age: 54
    // property real patient_weight: 90.0
    // property string patient_mode: ""

    // property int complete_rectWidth:72
    // property int y_calculation : 1208
    // property int topRow_rectWidth:y_calculation/4
    // property int topRow_rectHeight:45

    // property string pressure_color:"#CC6633"
    // property string flow_color:"#429B23"
    // property string volume_color:"#2F77AB"
    // property string o2_color:"#863E98"
    // property string co2_color:"#CFCFCF"
    // property string rect_body_color:"#1A2230"
    // property string border_color:"#303C51"
    // property string txt_color: "#B2B8C2"
    // property real   font_pixel_size: 19
    // // property string onClicked_Menucolor_Mint:"#3eb489"

    // property real rect_control_btn_height:60
    // property real rect_control_btn_width:100

    // property bool inStartMenuClicked: false
    // property bool isMenu_O2Clicked: false
    // property bool isMenu_ScreensClicked: false
    // property bool isMenu_UserviewClicked: false
    // property bool isMenu_ToolsClicked: false
    // property bool isMenu_SettingsClicked: false
    // property bool isMenu_StartClicked:false
    // property int  selectedScreenNo:1

    // property string onClicked_MenuColor:rect_body_color
    // property string menuListColor:"#2F4164"



    Rectangle{
        // anchors.centerIn: parent
        width: 1600 //parent.width
        height: 850 //parent.height
        radius:10
        anchors.left:parent.left
        anchors.leftMargin:75
        anchors.top:parent.top
        anchors.topMargin:50
        color:"transparent"

        Rectangle{
            width:700
            height:650
            radius: 50
            color:subblock_clr
            opacity:0.3
        }

        Rectangle{
            id:flowLine1
            width:40
            height:flowLineHeight
            color:flowLine_clr
            anchors.top:parent.top
            anchors.topMargin: 215
            anchors.left:parent.left
            anchors.leftMargin: 40
        }
        Component{
            id:mf1Comp
            Item{
                property color shapeColor: "#4169e1"
                Shape{
                    ShapePath{
                        fillColor: "transparent"
                        strokeColor: shapeColor
                        strokeWidth: 6
                        startX: 0
                        startY:20
                        PathLine{x:0;y:20}
                        PathLine{x:20;y:0}
                        PathLine{x:40;y:20}
                        PathLine{x:20;y:40}
                        PathLine{x:0;y:20}
                    }
                    Shape{
                        ShapePath{
                            fillColor: "transparent"
                            strokeColor: shapeColor
                            strokeWidth: 6
                            startX: 0
                            startY:20
                            PathLine{x:20;y:0}
                            PathLine{x:20;y:20}
                        }
                    }
                }
            }
        }
        Loader{

            id:mf1Loader
            sourceComponent:mf1Comp
            anchors.top:parent.top
            anchors.topMargin: 193
            anchors.left:parent.left
            anchors.leftMargin: 80
            onLoaded: {
                if (item) {
                    mf1Animation.target = item;
                }
            }
        }
        Rectangle{
            id:flowLine2
            width:30
            height:flowLineHeight
            color:flowLine_clr
            anchors.top:parent.top
            anchors.topMargin: 215
            anchors.left:parent.left
            anchors.leftMargin: 120
        }
        Component{
            id:cv1
            Item{
                property color shapeColor:"green"
                Rectangle{
                    width:100
                    height:100
                    color:"transparent"
                    Shape{
                        ShapePath{
                            fillColor: shapeColor
                            strokeColor: shapeColor
                            strokeWidth: 6
                            startX:30
                            startY: 40
                            PathLine{x:30;y:40}
                            PathLine{x:50;y:20}
                            PathLine{x:30;y:40}
                            PathLine{x:50;y:60}

                        }
                    }
                    Rectangle{
                        width:30
                        height:30
                        radius:30
                        border.color:shapeColor
                        color:"transparent"
                        border.width:4
                        anchors.right:parent.right
                        anchors.rightMargin: 30
                        anchors.top:parent.top
                        anchors.topMargin: 25
                    }
                }
            }
        }
        Loader{
            id:cv1Loadery
            sourceComponent: cv1
            anchors.left:parent.left
            anchors.leftMargin:124
            anchors.top: parent.top
            anchors.topMargin: 173
            onLoaded: {
                if (item) {
                    cv1Animation.target = item;
                }
            }
        }
        Rectangle{
            id:flowLine3
            width:30
            height:flowLineHeight
            color:flowLine_clr
            anchors.top:parent.top
            anchors.topMargin: 215
            anchors.left:parent.left
            anchors.leftMargin: 193
        }
        Rectangle{
            id:flowLine4
            width:flowLineWidth
            height:221
            color:flowLine_clr
            anchors.top:parent.top
            anchors.topMargin: 215
            anchors.left:parent.left
            anchors.leftMargin: 223
        }
        Rectangle{
            id:flowLine5
            width:25
            height:flowLineHeight
            color:flowLine_clr
            anchors.top:parent.top
            anchors.topMargin: 335
            anchors.left:parent.left
            anchors.leftMargin: 223
        }

        Rectangle{
            id:sv1
            width:30
            height:90
            color:"transparent"
            border.color: rect_Color_pr_pv_sv
            border.width:2
            anchors.left:parent.left
            anchors.leftMargin: 248
            anchors.top:parent.top
            anchors.topMargin: 290
            Text{
                id:sv1Txt
                text:"SV1"
                anchors.centerIn:parent
                color:txt_clr
                font.pointSize: font_p1Size
                font.family: font_family
            }
            MouseArea {
                id: sv1HoverArea
                anchors.fill: parent
                hoverEnabled: true
                onEntered: {
                    showProductPopup("SV1", sv1);

                }

                onExited: {
                    productPopup.visible = false
                }
            }

        }

        Rectangle{
            id:flowLine6
            width:25
            height:flowLineHeight
            color:flowLine_clr
            anchors.top:parent.top
            anchors.topMargin: 335
            anchors.left:parent.left
            anchors.leftMargin: 278
        }
        Rectangle{
            id:flowLine7
            width:flowLineWidth
            height:291
            color:flowLine_clr
            anchors.top:parent.top
            anchors.topMargin: 235
            anchors.left:parent.left
            anchors.leftMargin: 302
        }
        Rectangle{
            id:flowLine8
            width:30
            height:flowLineHeight
            color:flowLine_clr
            anchors.top:parent.top
            anchors.topMargin: 235
            anchors.left:parent.left
            anchors.leftMargin: 303
        }
        //**********pr1Rect********\\
        Rectangle{
            id:pr1
            width:60
            height:60
            color:"transparent"
            property int sensorIndex: 0

            border.color: started ? pr1_strokeclr : rect_Color_pr_pv_sv
            border.width:2
            anchors.top:parent.top
            anchors.topMargin: 200
            anchors.left:parent.left
            anchors.leftMargin: 333


            Text{
                id:pr1Txt
                text:"PR1"
                anchors.centerIn:parent
                color: started ? pr1_strokeclr : txt_clr
                font.pointSize: font_p1Size
                font.family: font_family
            }

            MouseArea {
                id: pr1HoverArea
                anchors.fill: parent
                hoverEnabled: true
                onEntered: {
                    showProductPopup("PR1", pr1);

                }


                onExited: {
                    productPopup.visible = false
                }
            }

        }
        Rectangle{
            id:flowLine9
            width:30
            height:flowLineHeight
            color:flowLine_clr
            anchors.top:parent.top
            anchors.topMargin: 380
            anchors.left:parent.left
            anchors.leftMargin: 303
        }
        //*********PR2Rect*******************\\
        Rectangle{
            id:pr2
            width:60
            height:60
            color:"transparent"
            property int sensorIndex: 1

            border.color: started ? pr2_strokeclr : rect_Color_pr_pv_sv
            border.width:2
            anchors.top:parent.top
            anchors.topMargin: 350
            anchors.left:parent.left
            anchors.leftMargin: 333

            Text{
                id:pr2Txt
                text:"PR2"
                anchors.centerIn:parent
                color:started ? pr2_strokeclr : txt_clr
                font.pointSize: font_p1Size
                font.family: font_family
            }
            MouseArea {
                id: pr2HoverArea
                anchors.fill: parent
                hoverEnabled: true
                onEntered: {
                    showProductPopup("PR1", pr2);

                }


                onExited: {
                    productPopup.visible = false
                }
            }

        }
        Rectangle{
            id:flowLine10
            width:30
            height:flowLineHeight
            color:flowLine_clr
            anchors.top:parent.top
            anchors.topMargin: 525
            anchors.left:parent.left
            anchors.leftMargin: 303
        }
        //*************pr3Rect************\\
        Rectangle{
            id:pr3
            width:60
            height:60
            color:"transparent"
            property int sensorIndex: 2

            border.color: started ? pr3_strokeclr : rect_Color_pr_pv_sv
            border.width:2
            anchors.top:parent.top
            anchors.topMargin: 495
            anchors.left:parent.left
            anchors.leftMargin: 333

            Text{
                id:pr3Txt
                text:"PR3"
                anchors.centerIn:parent
                color:started ? pr3_strokeclr : txt_clr
                font.pointSize: font_p1Size
                font.family: font_family
            }
            MouseArea {
                id: pr3HoverArea
                anchors.fill: parent
                hoverEnabled: true
                onEntered: {
                    showProductPopup("PR1", pr3);

                }


                onExited: {
                    productPopup.visible = false
                }
            }

        }
        Rectangle{
            id:flowLine11
            width:60
            height:flowLineHeight
            color:flowLine_clr
            anchors.top:parent.top
            anchors.topMargin: 235
            anchors.left:parent.left
            anchors.leftMargin: 393
        }
        //************pv1Rect*********\\
        Rectangle{
            id:pv1
            width:30
            height:90
            color:"transparent"
            border.color: rect_Color_pr_pv_sv
            border.width:2
            anchors.top:parent.top
            anchors.topMargin: 190
            anchors.left:parent.left
            anchors.leftMargin: 453
            Text{
                id:pv1Txt
                text:"PV1"
                anchors.centerIn:parent
                color:txt_clr
                font.pointSize: font_p1Size
                font.family: font_family
            }
            MouseArea {
                id: pv1HoverArea
                anchors.fill: parent
                hoverEnabled: true
                onEntered: {
                    showProductPopup("PV1", pv1);
                }


                onExited: {
                    productPopup.visible = false
                }
            }

        }
        Rectangle{
            id:flowLine12
            width:20
            height:flowLineHeight
            color:flowLine_clr
            anchors.top:parent.top
            anchors.topMargin: 235
            anchors.left:parent.left
            anchors.leftMargin: 483
        }
        Rectangle{
            id:flowLine13
            width:flowLineWidth
            height:120
            color:flowLine_clr
            anchors.top:parent.top
            anchors.topMargin: 235
            anchors.left:parent.left
            anchors.leftMargin: 503
        }
        Rectangle{
            id:flowLine14
            width:20
            height:flowLineHeight
            color:flowLine_clr
            anchors.top:parent.top
            anchors.topMargin: 350
            anchors.left:parent.left
            anchors.leftMargin: 483
        }
        Rectangle{
            id:pv2
            width:30
            height:90
            color:"transparent"
            border.color: rect_Color_pr_pv_sv
            border.width:2
            anchors.top:parent.top
            anchors.topMargin: 295
            anchors.left:parent.left
            anchors.leftMargin: 453
            Text{
                id:pv2Txt
                text:"PV2"
                anchors.centerIn:parent
                color:txt_clr
                font.pointSize: font_p1Size
                font.family: font_family
            }
            MouseArea {
                id: pv2HoverArea
                anchors.fill: parent
                hoverEnabled: true
                onEntered: {
                    showProductPopup("PV1", pv2);

                }


                onExited: {
                    productPopup.visible = false
                }
            }

        }
        Rectangle{
            id:flowLine15
            width:20
            height:flowLineHeight
            color:flowLine_clr
            anchors.top:parent.top
            anchors.topMargin: 350
            anchors.left:parent.left
            anchors.leftMargin: 433
        }
        Rectangle{
            id:flowLine16
            width:flowLineWidth
            height:120
            color:flowLine_clr
            anchors.top:parent.top
            anchors.topMargin: 350
            anchors.left:parent.left
            anchors.leftMargin: 433
        }
        Rectangle{
            id:flowLine17
            width:20
            height:flowLineHeight
            color:flowLine_clr
            anchors.top:parent.top
            anchors.topMargin: 470
            anchors.left:parent.left
            anchors.leftMargin: 433
        }
        //**********pv3 rect***********\\
        Rectangle{
            id:pv3
            width:30
            height:90
            color:"transparent"
            border.color: rect_Color_pr_pv_sv
            border.width:2
            anchors.top:parent.top
            anchors.topMargin: 400
            anchors.left:parent.left
            anchors.leftMargin: 453
            Text{
                id:pv3Txt
                text:"PV3"
                anchors.centerIn:parent
                color:txt_clr
                font.pointSize: font_p1Size
                font.family: font_family
            }
            MouseArea {
                id: pv3HoverArea
                anchors.fill: parent
                hoverEnabled: true
                onEntered: {
                    showProductPopup("PV1", pv3);
                }


                onExited: {
                    productPopup.visible = false
                }
            }

        }
        Rectangle{
            id:flowLine18
            width:flowLineWidth
            height:116
            color:flowLine_clr
            anchors.top:parent.top
            anchors.topMargin: 355
            anchors.left:parent.left
            anchors.leftMargin: 503
        }
        Rectangle{
            id:flowLine19
            width:20
            height:flowLineHeight
            color:flowLine_clr
            anchors.top:parent.top
            anchors.topMargin: 470
            anchors.left:parent.left
            anchors.leftMargin: 483
        }
        Rectangle{
            id:flowLine20
            width:40
            height:flowLineHeight
            color:flowLine_clr
            anchors.top:parent.top
            anchors.topMargin: 380
            anchors.left:parent.left
            anchors.leftMargin: 393
        }
        Rectangle{
            id:flowLine21
            width:30
            height:flowLineHeight
            color:flowLine_clr
            anchors.top:parent.top
            anchors.topMargin: 300
            anchors.left:parent.left
            anchors.leftMargin: 507
        }
        Rectangle{
            id:sv2
            width:30
            height:90
            color:"transparent"
            border.color: rect_Color_pr_pv_sv
            border.width:2
            anchors.top:parent.top
            anchors.topMargin: 230
            anchors.left:parent.left
            anchors.leftMargin: 537
            Text{
                id:sv2Txt
                text:"SV2"
                anchors.centerIn:parent
                color:txt_clr
                font.pointSize: font_p1Size
                font.family: font_family
            }
            MouseArea {
                id: sv2HoverArea
                anchors.fill: parent
                hoverEnabled: true
                onEntered: {
                    showProductPopup("SV1", sv2);
                }


                onExited: {
                    productPopup.visible = false
                }
            }
        }

        Rectangle{
            id:flowLine22
            width:34
            height:flowLineHeight
            color:flowLine_clr
            anchors.top:parent.top
            anchors.topMargin: 280
            anchors.left:parent.left
            anchors.leftMargin: 567
        }
        Rectangle{
            id:flowLine23
            width:flowLineWidth
            height:35
            color:flowLine_clr
            anchors.top:parent.top
            anchors.topMargin: 245
            anchors.left:parent.left
            anchors.leftMargin: 600
        }
        Rectangle{
            id:flowLine24
            width:185
            height:flowLineHeight
            color:flowLine_clr
            anchors.top:parent.top
            anchors.topMargin: 245
            anchors.left:parent.left
            anchors.leftMargin: 600
        }
        Rectangle{
            id:flowLine25
            width:57
            height:flowLineHeight
            color:flowLine_clr
            anchors.top:parent.top
            anchors.topMargin: 525
            anchors.left:parent.left
            anchors.leftMargin: 393
        }
        Rectangle{
            id:ppr1
            width:50
            height:30
            color:"transparent"
            property int sensorIndex: 3

            border.color: started ? ppr_strokeclr : rect_Color_pr_pv_sv

            border.width:2
            anchors.top:parent.top
            anchors.topMargin: 510
            anchors.left:parent.left
            anchors.leftMargin: 450

            Text{
                id:ppr1Txt
                text:"PPR1"
                anchors.centerIn:parent
                color: started ? ppr_strokeclr : txt_clr

                font.pointSize: font_p1Size
                font.family: font_family
            }
            MouseArea {
                id: ppr1HoverArea
                anchors.fill: parent
                hoverEnabled: true
                onEntered: {
                    showProductPopup("PPR1", ppr1);
                }


                onExited: {
                    productPopup.visible = false
                }
            }

        }


        Rectangle{
            id:flowLine30
            width:30
            height:flowLineHeight
            color:flowLine_clr
            anchors.top:parent.top
            anchors.topMargin: 435
            anchors.left:parent.left
            anchors.leftMargin: 193
        }
        Loader{
            id:cv2loader
            sourceComponent: cv1
            anchors.left:parent.left
            anchors.leftMargin:124
            anchors.top: parent.top
            anchors.topMargin: 398
            onLoaded: {
                if (item) {
                    cv2Animation.target = item;
                }
            }
        }
        Rectangle{
            id:flowLine31
            width:30
            height:flowLineHeight
            color:flowLine_clr
            anchors.top:parent.top
            anchors.topMargin: 435
            anchors.left:parent.left
            anchors.leftMargin: 120
        }
        Loader{
            id:mf2Loader
            sourceComponent:mf1Comp
            anchors.top:parent.top
            anchors.topMargin: 417
            anchors.left:parent.left
            anchors.leftMargin: 80

        }
        Rectangle{
            id:flowLine32
            width:40
            height:flowLineHeight
            color:flowLine_clr
            anchors.top:parent.top
            anchors.topMargin: 435
            anchors.left:parent.left
            anchors.leftMargin: 40
        }

        //***************Text*****************\\
        Rectangle{
            id:mf1Txt
            width:50
            height:50
            color:"transparent"
            anchors.left: parent.left
            anchors.leftMargin:75
            anchors.top:parent.top
            anchors.topMargin: 230
            Text{
                text:"MF1"
                anchors.centerIn:parent
                color:txt_clr
                font.pointSize: font_p1Size
                font.family: font_family
            }
            // MouseArea {
            //     id: mf1HoverArea
            //     anchors.fill: parent
            //     hoverEnabled: true
            //     onEntered: {
            //         showProductPopup("MF1", mf1);

            //     }


            //     onExited: {
            //         productPopup.visible = falsec
            //     }
            // }

        }
        Rectangle{
            id:cv1Txt
            width:50
            height:50
            color:"transparent"
            anchors.left: parent.left
            anchors.leftMargin:155
            anchors.top:parent.top
            anchors.topMargin: 230
            Text{
                text:"CV1"
                anchors.centerIn:parent
                color:txt_clr
                font.pointSize: font_p1Size
                font.family: font_family
            }
        }
        Rectangle{
            id:mf2Txt
            width:50
            height:50
            color:"transparent"
            anchors.left: parent.left
            anchors.leftMargin:75
            anchors.top:parent.top
            anchors.topMargin: 450
            Text{
                text:"MF2"
                anchors.centerIn:parent
                color:txt_clr
                font.pointSize: font_p1Size
                font.family: font_family
            }
        }
        Rectangle{
            id:cv2Txt
            width:50
            height:50
            color:"transparent"
            anchors.left: parent.left
            anchors.leftMargin:155
            anchors.top:parent.top
            anchors.topMargin: 450
            Text{
                text:"CV2"
                anchors.centerIn:parent
                color:txt_clr
                font.pointSize: font_p1Size
                font.family: font_family
            }
        }
        Rectangle{
            id:hospitalLineTxt
            width:100
            height:50
            color:"transparent"
            anchors.right: parent.right
            anchors.rightMargin:1530
            anchors.top:parent.top
            anchors.topMargin: 184
            // border.color: "#B2B9C6"
            rotation: 270
            Text{
                text:"Hospital Line\n 0-10 bars"
                anchors.centerIn:parent
                color:"#B2B9C6"
                font.pointSize: 9
                font.family: font_family
            }
        }
        Rectangle{
            id:cylinderLineTxt
            width:100
            height:50
            color:"transparent"
            anchors.right: parent.right
            anchors.rightMargin:1530
            anchors.top:parent.top
            anchors.topMargin: 410
            rotation: 270
            // border.color: "#B2B9C6"
            Text{
                text:"Cylinder Line\n 0-10 bars"
                anchors.centerIn:parent
                color:"#B2B9C6"
                font.pointSize: 9
                font.family: font_family
            }
        }
        Rectangle{
            id:manifoldTxt
            width:100
            height:50
            color:"transparent"
            anchors.left:parent.left
            anchors.leftMargin: 25
            anchors.top:parent.top
            anchors.topMargin: 10
            Text{
                text:"Manifold Block"
                font.pointSize: 11
                color:"#B2B9C6"
                anchors.centerIn: parent
            }
        }

        //*********************************Animation*************************************************************\\

        PropertyAnimation {
            id: flowLine1Animation
            target: flowLine1
            property: "color"
            from: flowLine_clr
            to: animation_clr
            duration: 1000
        }
        PropertyAnimation {
            id: flowLine2Animation
            target: flowLine2
            property: "color"
            from: flowLine_clr
            to: animation_clr
            duration: 1000
        }
        PropertyAnimation {
            id: flowLine3Animation
            target: flowLine3
            property: "color"
            from: flowLine_clr
            to: animation_clr
            duration: 1000
        }
        PropertyAnimation {
            id: flowLine4Animation
            target: flowLine4
            property: "color"
            from: flowLine_clr
            to: animation_clr
            duration: 1000
        }
        PropertyAnimation {
            id: flowLine5Animation
            target: flowLine5
            property: "color"
            from: flowLine_clr
            to: animation_clr
            duration: 1000
        }
        PropertyAnimation {
            id: flowLine6Animation
            target: flowLine6
            property: "color"
            from: flowLine_clr
            to: animation_clr
            duration: 1000
        }
        PropertyAnimation {
            id: flowLine7Animation
            target: flowLine7
            property: "color"
            from: flowLine_clr
            to: animation_clr
            duration: 1000
        }
        PropertyAnimation {
            id: flowLine8Animation
            target: flowLine8
            property: "color"
            from: flowLine_clr
            to: animation_clr
            duration: 1000
        }
        PropertyAnimation {
            id: flowLine9Animation
            target: flowLine9
            property: "color"
            from: flowLine_clr
            to: animation_clr
            duration: 1000
        }
        PropertyAnimation {
            id: flowLine10Animation
            target: flowLine10
            property: "color"
            from: flowLine_clr
            to: animation_clr
            duration: 1000
        }
        PropertyAnimation {
            id: flowLine11Animation
            target: flowLine11
            property: "color"
            from: flowLine_clr
            to: animation_clr
            duration: 1000
        }
        PropertyAnimation {
            id: flowLine12Animation
            target: flowLine12
            property: "color"
            from: flowLine_clr
            to: animation_clr
            duration: 1000
        }
        PropertyAnimation {
            id: flowLine13Animation
            target: flowLine13
            property: "color"
            from: flowLine_clr
            to: animation_clr
            duration: 1000
        }
        PropertyAnimation {
            id: flowLine14Animation
            target: flowLine14
            property: "color"
            from: flowLine_clr
            to: animation_clr
            duration: 1000
        }
        PropertyAnimation {
            id: flowLine15Animation
            target: flowLine15
            property: "color"
            from: flowLine_clr
            to: animation_clr
            duration: 1000
        }
        PropertyAnimation {
            id: flowLine16Animation
            target: flowLine16
            property: "color"
            from: flowLine_clr
            to: animation_clr
            duration: 1000
        }
        PropertyAnimation {
            id: flowLine17Animation
            target: flowLine17
            property: "color"
            from: flowLine_clr
            to: animation_clr
            duration: 1000
        }

        PropertyAnimation {
            id: flowLine20Animation
            target: flowLine20
            property: "color"
            from: flowLine_clr
            to: animation_clr
            duration: 1000
        }
        PropertyAnimation {
            id: flowLine25Animation
            target: flowLine25
            property: "color"
            from: flowLine_clr
            to: animation_clr
            duration: 1000
        }


        PropertyAnimation {
            id: flowLine21Animation
            target: flowLine21
            property: "color"
            from: flowLine_clr
            to: animation_clr
            duration: 1000
        }
        //        PropertyAnimation {
        //            id: flowLine28Animation
        //            target: flowLine28
        //            property: "color"
        //            from: flowLine_clr
        //            to: animation_clr
        //            duration: 1000
        //        }
        PropertyAnimation {
            id: flowLine30Animation
            target: flowLine30
            property: "color"
            from: flowLine_clr
            to: animation_clr
            duration: 1000
        }
        PropertyAnimation {
            id: pv1Animation
            target: pv1
            property: "border.color"
            from: comp_clr
            to: error_clr2
            duration: 1000
        }
        PropertyAnimation {
            id: pv2Animation
            target: pv2
            property: "border.color"
            from: comp_clr
            to: error_clr2
            duration: 1000
        }
        PropertyAnimation {
            id: sv2Animation
            target: sv2
            property: "border.color"
            from: comp_clr
            to: clean_clr2
            duration: 1000
        }
        PropertyAnimation {
            id: sv3Animation
            target: sv3
            property: "border.color"
            from: comp_clr
            to: clean_clr2
            duration: 1000
        }
        // PropertyAnimation {
        //     id: pr1Animation
        //     target: pr1
        //     property: "border.color"
        //     from: comp_clr
        //     to: clean_clr2
        //     duration: 1000
        // }
        // PropertyAnimation {
        //     id: pr2Animation
        //     target: pr2
        //     property: "border.color"
        //     from: comp_clr
        //     to: clean_clr2
        //     duration: 1000
        // }
        // PropertyAnimation {
        //     id: pr3Animation
        //     target: pr3
        //     property: "border.color"
        //     from: comp_clr
        //     to: clean_clr2
        //     duration: 1000
        // }
         PropertyAnimation {
            id: pv3Animation
            target: pv3
            property: "border.color"
            from: comp_clr
            to: clean_clr2
            duration: 1000
        }
        PropertyAnimation {
            id: ppr1Animation
            target: ppr1
            property: "border.color"
            from: comp_clr
            to: clean_clr2
            duration: 1000
        }
        PropertyAnimation {
            id: sv1Animation
            target: sv1
            property: "border.color"
            from: comp_clr
            to: clean_clr2
            duration: 1000
        }

        //****************************Text  Animation************************************\\

        PropertyAnimation{
            id:sv1TxtAnimation
            target: sv1Txt
            property: "color"
            from: comp_clr
            to: clean_clr2
            duration: 1000
        }
        // PropertyAnimation{
        //     id:pr1TxtAnimation
        //     target: pr1Txt
        //     property: "color"
        //     from: comp_clr
        //     to: clean_clr2
        //     duration: 1000
        // }
        // PropertyAnimation{
        //     id:pr2TxtAnimation
        //     target: pr2Txt
        //     property: "color"
        //     from: comp_clr
        //     to: clean_clr2
        //     duration: 1000
        // }
        // PropertyAnimation{
        //     id:pr3TxtAnimation
        //     target: pr3Txt
        //     property: "color"
        //     from: comp_clr
        //     to: clean_clr2
        //     duration: 1000
        // }
        PropertyAnimation{
            id:pv3TxtAnimation
            target: pv3Txt
            property: "color"
            from: comp_clr
            to: clean_clr2
            duration: 1000
        }
        PropertyAnimation{
            id:ppr1TxtAnimation
            target: ppr1Txt
            property: "color"
            from: comp_clr
            to: clean_clr2
            duration: 1000
        }
        PropertyAnimation{
            id:sv2TxtAnimation
            target: sv2Txt
            property: "color"
            from: comp_clr
            to: clean_clr2
            duration: 1000
        }
        PropertyAnimation{
            id:pv1TxtAnimation
            target: pv1Txt
            property: "color"
            from: comp_clr
            to: error_clr2
            duration: 1000
        }
        PropertyAnimation{
            id:pv2TxtAnimation
            target: pv2Txt
            property: "color"
            from: comp_clr
            to: error_clr2
            duration: 1000
        }
        PropertyAnimation{
            id:sv3TxtAnimation
            target: sv3Txt
            property: "color"
            from: comp_clr
            to: clean_clr2
            duration: 1000
        }
        PropertyAnimation {
            id: mf1Animation
            target: mf1Loader
            property: "shapeColor"
            from:comp_clr
            to: animation_clr
            duration: 1000
        }

        PropertyAnimation {
            id: cv1Animation
            target: cv1Loader
            property: "shapeColor"
            from:comp_clr
            to: animation_clr
            duration: 1000
        }
        PropertyAnimation {
            id: cv2Animation
            target: cv2Loader
            property: "shapeColor"
            from:comp_clr
            to: animation_clr
            duration: 1000
        }

        Loader{
            id:p1Loader
            sourceComponent: pressureSensorComp

            anchors.left:parent.left
            anchors.leftMargin: 275
            anchors.top: parent.top
            anchors.topMargin: 400
            // property int sensorIndex: 0

            Rectangle{
                anchors.fill: parent

                Text{
                    id:p1Rect

                    text:"P1"

                    color: "green"
                    font.bold: true
                    anchors.top:parent.top
                    anchors.topMargin: 26
                    anchors.left:parent.left
                    anchors.leftMargin: 15
                    font.pointSize: font_p1Size
                    font.family: font_family
                }

            }
        }
        Loader{
            id:p2Loader

            sourceComponent: pressureSensorComp
            anchors.left:parent.left
            anchors.leftMargin: 395
            anchors.top: parent.top
            anchors.topMargin: 190
            // property int sensorIndex: 1

            Rectangle{
                color:"transparent"
                Text{
                    text:"P2"
                    color:"green"
                    font.bold: true
                    anchors.top:parent.top
                    anchors.topMargin: 26
                    anchors.left:parent.left
                    anchors.leftMargin: 15
                    font.pointSize: font_p1Size
                    font.family: font_family
                }
            }
        }
        Loader{
            id:p3Loader

            sourceComponent: pressureSensorComp
            anchors.left:parent.left
            anchors.leftMargin: 390
            anchors.top: parent.top
            anchors.topMargin: 340
            //property int sensorIndex: 2

            Rectangle{
                color:"transparent"
                Text{
                    text:"P3"
                    color: "green"
                    font.bold: true
                    anchors.top:parent.top
                    anchors.topMargin: 26
                    anchors.left:parent.left
                    anchors.leftMargin: 15
                    font.pointSize: font_p1Size
                    font.family: font_family
                }
            }
        }
        Loader{
            id:p4Loader

            sourceComponent: pressureSensorComp
            anchors.left:parent.left
            anchors.leftMargin: 395
            anchors.top: parent.top
            anchors.topMargin: 480
            //property int sensorIndex: 3

            Rectangle{
                color:"transparent"
                Text{
                    text:"P4"
                    color: "green"
                    font.bold: true
                    anchors.top:parent.top
                    anchors.topMargin: 26
                    anchors.left:parent.left
                    anchors.leftMargin: 15
                    font.pointSize: font_p1Size
                    font.family: font_family
                }
            }
        }
        Loader{
            id:p5Loader

            sourceComponent: pressureSensorComp
            anchors.left:parent.left
            anchors.leftMargin: 495
            anchors.top: parent.top
            anchors.topMargin: 260
            //property int sensorIndex: 4

            Rectangle{
                color:"transparent"
                Text{
                    text:"P5"
                    color: "green"
                    font.bold: true
                    anchors.top:parent.top
                    anchors.topMargin: 26
                    anchors.left:parent.left
                    anchors.leftMargin: 15
                    font.pointSize: font_p1Size
                    font.family: font_family
                }
            }
        }



        //************************************BLOWER BLOCK******************************\\

        Rectangle{
            id:blowerBlock
            width:480
            height:380
            color:subblock_clr
            opacity: 0.3
            radius:30
            anchors.left: parent.left
            anchors.margins: 730
            anchors.top:parent.top
            anchors.topMargin: 20

        }
        Component{
            id:hf1Comp
            Item {

                Rectangle{
                    id:hf1
                    width:40
                    height:40
                    color:"transparent"
                    border.color: rect_Color_pr_pv_sv

                    Text{
                        id:hf1txt
                        text:"HF1"
                        color:txt_clr
                        anchors.centerIn: parent
                        font.pointSize: font_p1Size
                        font.family: font_family
                    }

                }
            }
        }
        Loader{
            sourceComponent: hf1Comp

            anchors.left: parent.left
            anchors.margins: 745
            anchors.top:parent.top
            anchors.topMargin: 8
        }
        Rectangle{
            id:flowLine33
            height:200
            width:flowLineWidth
            color:flowLine_clr
            anchors.left: parent.left
            anchors.margins: 760
            anchors.top:parent.top
            anchors.topMargin: 48
        }

        Rectangle{
            id:bf1
            width:100
            height:70
            color:"transparent"
            border.color: rect_Color_pr_pv_sv
            anchors.top:parent.top
            anchors.topMargin: 210
            anchors.left:parent.left
            anchors.leftMargin: 785
            Text{
                id:hf1txt
                text:"BF1"
                color:txt_clr
                anchors.centerIn: parent
                font.pointSize: font_p1Size
                font.family: font_family
            }
            // MouseArea {
            //     id: bf1HoverArea
            //     anchors.fill: parent
            //     hoverEnabled: true
            //     onEntered: {
            //         showProductPopup("BF1", bf1);

            //     }


            //     onExited: {
            //         productPopup.visible = false
            //     }
            // }

        }
        Rectangle{
            id:flowLine34
            width:155
            height:flowLineHeight
            color:flowLine_clr
            anchors.top:parent.top
            anchors.topMargin: 245
            anchors.left:parent.left
            anchors.leftMargin: 885
        }
        Rectangle{
            id:flowLine35
            width: flowLineWidth
            height:30
            color:flowLine_clr
            anchors.top:parent.top
            anchors.topMargin: 215
            anchors.left:parent.left
            anchors.leftMargin: 950
        }
        Rectangle{
            id:sfv4
            width:70
            height:50
            color:"transparent"
            border.color: rect_Color_pr_pv_sv
            anchors.top:parent.top
            anchors.topMargin: 165
            anchors.left:parent.left
            anchors.leftMargin: 920
            Text{
                id:sfv4txt
                text:"SFV4"
                color:txt_clr
                anchors.centerIn: parent
                font.pointSize: font_p1Size
                font.family: font_family
            }

        }
        Component {
            id: pressureSensorComp

            Item {
                function getStrokeColor(index) {
                    switch (index) {
                    case 0: return pr1_strokeclr;
                    case 1: return pr2_strokeclr ;
                    case 2: return pr3_strokeclr ;
                    case 3: return ppr_strokeclr;
                    case 4: return co2s_strokeclr;
                    case 5: return o2s_strokeclr;
                    default: return "gray";
                    }
                }
                Shape {
                    anchors.centerIn: parent



                    ShapePath {
                        fillColor: "transparent"
                        // strokeColor: getStrokeColor(sensorIndex)
                        strokeColor:"green"

                        strokeWidth: 2
                        startX: 10
                        startY: 50
                        PathLine { x: 10; y: 50 }
                        PathLine { x: 10; y: 20 }
                        PathLine { x: 40; y: 20 }
                        PathLine { x: 40; y: 50 }
                        PathLine { x: 10; y: 50 }
                        strokeStyle: ShapePath.DashLine
                        dashPattern: [1, 2]

                    }

                }
            }
        }




        Loader{
            id:p6Loader
            //property int sensorIndex: 5

            anchors.top:parent.top
            anchors.topMargin: 217
            anchors.left:parent.left
            anchors.leftMargin: 990
            Rectangle{
                color:"transparent"
                Text{
                    text:"P6"
                    color:data.ps06OutOfRange ? "red" : "green"
                    anchors.top:parent.top
                    anchors.topMargin: 26
                    anchors.left:parent.left
                    anchors.leftMargin: 18
                    font.pointSize: font_p1Size
                    font.family: font_family
                }
            }

        }
        Rectangle{
            id:flowLine36
            width:flowLineWidth
            height:106
            color:flowLine_clr
            anchors.top:parent.top
            anchors.topMargin: 140
            anchors.left:parent.left
            anchors.leftMargin: 1040
        }
        Rectangle{
            id:sv3
            width:100
            height:35
            color:"transparent"
            border.color: rect_Color_pr_pv_sv
            anchors.top:parent.top
            anchors.topMargin: 105
            anchors.left:parent.left
            anchors.leftMargin: 990
            Text{
                id:sv3Txt
                text:"SV3"
                anchors.centerIn:parent
                color:txt_clr
                font.pointSize: font_p1Size
                font.family: font_family
            }
            MouseArea {
                id: sv3HoverArea
                anchors.fill: parent
                hoverEnabled: true
                onEntered: {
                    showProductPopup("SV1", sv3);

                }


                onExited: {
                    productPopup.visible = false
                }
            }
        }
        Rectangle{
            id:flowLine37
            width:245
            height:flowLineHeight
            color:flowLine_clr
            anchors.top:parent.top
            anchors.topMargin: 88
            anchors.left: parent.left
            anchors.margins: 760
        }
        Rectangle{
            id:flowLine38
            width:flowLineWidth
            height:17
            color:flowLine_clr
            anchors.top:parent.top
            anchors.topMargin: 88
            anchors.left: parent.left
            anchors.margins: 1005
        }
        Rectangle{
            id:flowLine39
            width:flowLineWidth
            height:40
            color:flowLine_clr
            anchors.top:parent.top
            anchors.topMargin: 65
            anchors.left: parent.left
            anchors.margins: 1060
        }
        Rectangle{
            id:flowLine40
            width:40
            height:flowLineHeight
            color:flowLine_clr
            anchors.top:parent.top
            anchors.topMargin: 65
            anchors.left: parent.left
            anchors.margins: 1060
        }
        Rectangle{
            id:sfv5
            width:50
            height:45
            color:"transparent"
            border.color: rect_Color_pr_pv_sv
            anchors.top:parent.top
            anchors.topMargin: 45
            anchors.left: parent.left
            anchors.margins: 1100
            Text{
                id:sfv5_txt
                text:"SFV5"
                anchors.centerIn:parent
                color:txt_clr
                font.pointSize: font_p1Size
                font.family: font_family
            }
        }
        Rectangle{
            id:flowLine41
            width:180
            height:flowLineHeight
            color:flowLine_clr
            anchors.top:parent.top
            anchors.topMargin: 245
            anchors.left:parent.left
            anchors.leftMargin: 1040
        }
        Rectangle{
            id:flowLine42
            width:337
            height:flowLineHeight
            color:flowLine_clr
            anchors.top:parent.top
            anchors.topMargin: 310
            anchors.left:parent.left
            anchors.leftMargin: 567
        }
        Rectangle{
            id:flowLine43
            width:flowLineWidth
            height:65
            color:flowLine_clr
            anchors.top:parent.top
            anchors.topMargin: 246
            anchors.left:parent.left
            anchors.leftMargin: 903
        }
        Loader{
            id:p7Loader
            //property int sensorIndex: 6

            sourceComponent:pressureSensorComp
            anchors.top:parent.top
            anchors.topMargin: 276
            anchors.left:parent.left
            anchors.leftMargin: 803
            Rectangle{
                color:"transparent"
                Text{
                    text:"P7"
                    color: "green"
                    font.bold: true
                    anchors.top:parent.top
                    anchors.topMargin: 26
                    anchors.left:parent.left
                    anchors.leftMargin: 15
                    font.pointSize: font_p1Size
                    font.family: font_family
                }
            }
        }
        Rectangle{
            id:nrv01
            width:70
            height:30
            color:"transparent"
            border.color: rect_Color_pr_pv_sv
            anchors.top:parent.top
            anchors.topMargin: 232
            anchors.left:parent.left
            anchors.leftMargin: 1220
            Text{
                id:nrv01_txt
                text:"NRV-01"
                anchors.centerIn:parent
                color:txt_clr
                font.pointSize: font_p1Size
                font.family: font_family
            }
            MouseArea {
                id: nrvHoverArea
                anchors.fill: parent
                hoverEnabled: true
                onEntered: {
                    showProductPopup("NRV-01", nrv01);

                }


                onExited: {
                    productPopup.visible = false
                }
            }

        }
        Rectangle{
            id:flowLine44
            width:50
            height:flowLineHeight
            color:flowLine_clr
            anchors.top:parent.top
            anchors.topMargin: 245
            anchors.left:parent.left
            anchors.leftMargin: 1290
        }
        Rectangle{
            id:flowLine45
            width:flowLineWidth
            height:70
            color:flowLine_clr
            anchors.top:parent.top
            anchors.topMargin: 245
            anchors.left:parent.left
            anchors.leftMargin: 1340
        }
        Rectangle{
            id:patientblock
            width:70
            height:30
            color:"transparent"
            border.color: rect_Color_pr_pv_sv
            anchors.top:parent.top
            anchors.topMargin: 315
            anchors.left:parent.left
            anchors.leftMargin: 1310
            Text{
                id:patient_txt
                text:"Patient"
                anchors.centerIn:parent
                color:txt_clr
                font.pointSize: font_p1Size
                font.family: font_family
            }
        }
        Rectangle{
            id:flowLine48
            width:flowLineWidth
            height:100
            color:flowLine_clr
            anchors.top:parent.top
            anchors.topMargin: 345
            anchors.left:parent.left
            anchors.leftMargin: 1340
        }

        Rectangle{
            id:blower_txtRect
            width:100
            height:100
            anchors.left: parent.left
            anchors.leftMargin: 15
            color:"transparent"
            Text{
                id:blower_txt
                text:"Blower Block"
                font.pointSize: pcba_txt_size
                color:pcba_txt_color
                anchors.left: parent.left
                anchors.margins: 760
                anchors.top:parent.top
                anchors.topMargin: 355

            }
        }

        //*****************************EMI block****************************\\
        Rectangle{
            id:flowLine46
            width:177
            height:flowLineHeight
            color:flowLine_clr
            anchors.top:parent.top
            anchors.topMargin: 445
            anchors.left:parent.left
            anchors.leftMargin: 1164
        }
        Rectangle{
            id:em1
            width:140
            height:60
            color:"transparent"
            border.color: rect_Color_pr_pv_sv
            anchors.top:parent.top
            anchors.topMargin: 420
            anchors.left:parent.left
            anchors.leftMargin: 1024
            Text{
                id:em1_txt
                text:"EM-1"
                anchors.centerIn:parent
                color:txt_clr
                font.pointSize: font_p1Size
                font.family: font_family
            }
        }
        Rectangle{
            id:flowLine47
            width:100
            height:flowLineHeight
            color:flowLine_clr
            anchors.top:parent.top
            anchors.topMargin: 465
            anchors.left:parent.left
            anchors.leftMargin: 1164
        }
        Rectangle{
            id:hf2
            width:50
            height:30
            color:"transparent"
            border.color: rect_Color_pr_pv_sv
            anchors.top:parent.top
            anchors.topMargin: 455
            anchors.left:parent.left
            anchors.leftMargin: 1264
            Text{
                id:hf2_txt
                text:"HF-2"
                anchors.centerIn:parent
                color:txt_clr
                font.pointSize: font_p1Size
                font.family: font_family
            }
        }


        //***************************************************************************************\\

        Rectangle{
            id:exhaustLinea
            width:flowLineWidth
            height:13
            color:comp_clr
            anchors.top:parent.top
            anchors.topMargin: 496
            anchors.left:parent.left
            anchors.leftMargin: 470

        }
        Rectangle{
            id:exhaustLineb
            width:291
            height:flowLineHeight
            color:comp_clr
            anchors.top:parent.top
            anchors.topMargin: 496
            anchors.left:parent.left
            anchors.leftMargin: 470

        }
        Rectangle{
            id:exhaustLinec
            width:flowLineWidth
            height:250
            color:comp_clr
            anchors.top:parent.top
            anchors.topMargin: 246
            anchors.left:parent.left
            anchors.leftMargin: 760
        }
        Rectangle{
            id:controlLineA
            width:320
            height:flowLineHeight
            color:comp_clr
            anchors.top:parent.top
            anchors.topMargin: 520
            anchors.left:parent.left
            anchors.leftMargin: 500
        }
        Rectangle{
            id:controlLineb
            width:flowLineHeight
            height:61
            color:comp_clr
            anchors.top:parent.top
            anchors.topMargin: 460
            anchors.left:parent.left
            anchors.leftMargin: 820
        }

        Loader{
            id:p9Loader
           // property int sensorIndex: 8

            sourceComponent: pressureSensorComp
            anchors.top:parent.top
            anchors.topMargin: 400
            anchors.left:parent.left
            anchors.leftMargin: 1160
            Rectangle{
                color:"transparent"
                Text{
                    text:"P9"
                    color: "green"
                    anchors.top:parent.top
                    anchors.topMargin: 26
                    anchors.left:parent.left
                    anchors.leftMargin: 18
                    font.pointSize: font_p1Size
                    font.family: font_family
                }
            }

        }
        Loader{
            id:p8Loader
            //property int sensorIndex: 7

            sourceComponent: pressureSensorComp
            anchors.top:parent.top
            anchors.topMargin: 410
            anchors.left:parent.left
            anchors.leftMargin: 800
            Rectangle{
                color:"transparent"
                Text{
                    text:"P8"
                    color:"green"
                    anchors.top:parent.top
                    anchors.topMargin: 26
                    anchors.left:parent.left
                    anchors.leftMargin: 18
                    font.pointSize: font_p1Size
                    font.family: font_family
                }
            }

        }
        Loader {

            id: loader
        }
        Row{
            spacing: 10
            // anchors.fill: parent
            anchors.left: parent.left
            // anchors.margins:50
            anchors.leftMargin:50
            anchors.top:parent.top
            anchors.topMargin: 720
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
            Rectangle{
                id:main_PCB
                width:240
                height: rect_control_btn_height
                color:"transparent"
                border.color:"#B2B9C6"
                radius: 4
                Text{
                    id:txtmainpcb
                    text:"Main Controller PCB"
                    anchors.centerIn: parent
                    font.pointSize:pcba_txt_size
                    font.family:font_family
                    color: "#B2B9C6"
                    wrapMode:Text.wrap
                }
                MouseArea{
                    anchors.fill:parent
                    onClicked:{
                        var popupcomponent = Qt.createComponent("qrc:/MainPCB.qml");
                        loader.sourceComponent = popupcomponent;
                    }
                }
            }



}



        //        //****************************Gas Analyser block****************************************\\
        Rectangle{
            id:gasAnalyserBlock
            width:500
            height:320
            color:subblock_clr
            opacity: 0.3
            radius:30
            anchors.left: parent.left
            anchors.margins: 800
            anchors.top:parent.top
            anchors.topMargin: 490
        }
        Rectangle{
            id:vp1
            width:60
            height:30
            color:"transparent"
            border.color: rect_Color_pr_pv_sv
            anchors.left: parent.left
            anchors.margins: 840
            anchors.top:parent.top
            anchors.topMargin: 620
            Text{
                text:"VP1"
                color:txt_clr
                anchors.centerIn: parent
                font.pointSize: font_p1Size
                font.family: font_family
            }
        }
        Component{
            id:arrow
            Shape {
                anchors.centerIn:parent
                ShapePath {
                    fillColor: "#4169e1"
                    strokeColor: "#4169e1"
                    strokeWidth: 2
                    startX: 10
                    startY: 20
                    PathLine { x: 10; y: 20 }
                    PathLine{x:15;y:15}
                    PathLine{x:20;y:20}
                    PathLine { x: 10; y: 20 }


                }
            }
        }
        Loader{
            id:arrow1Loader
            sourceComponent:arrow
            anchors.left: parent.left
            anchors.margins: 865
            anchors.top:parent.top
            anchors.topMargin: 635
        }

        Rectangle{
            id:line1
            width:flowLineWidth
            height:60
            color:comp_clr
            anchors.top:parent.top
            anchors.topMargin: 650
            anchors.left:parent.left
            anchors.leftMargin: 880
        }
        Rectangle{
            id:line2
            width:30
            height:flowLineHeight
            color:comp_clr
            anchors.top:parent.top
            anchors.topMargin: 710
            anchors.left:parent.left
            anchors.leftMargin: 880
        }
        Rectangle{
            id:blankRect
            width:30
            height:30
            color:"#4169e1"
            anchors.top:parent.top
            anchors.topMargin: 693
            anchors.left:parent.left
            anchors.leftMargin: 910
        }
        Rectangle{
            id:line3
            width:30
            height:flowLineHeight
            color:comp_clr
            anchors.top:parent.top
            anchors.topMargin: 710
            anchors.left:parent.left
            anchors.leftMargin: 940
        }
        Loader{
            id:arrow2Loader
            sourceComponent:arrow
            anchors.left: parent.left
            anchors.margins: 985
            anchors.top:parent.top
            anchors.topMargin: 724
            rotation: 180
        }
        Rectangle{
            id:line4
            width:flowLineWidth
            height:60
            color:comp_clr
            anchors.top:parent.top
            anchors.topMargin: 650
            anchors.left:parent.left
            anchors.leftMargin: 969
        }
        Rectangle{
            id:o2s
            width:60
            height:30
            color:"transparent"
            property int sensorIndex: 5

            border.color: started ? o2s_strokeclr : rect_Color_pr_pv_sv
            anchors.left: parent.left
            anchors.margins: 950
            anchors.top:parent.top
            anchors.topMargin: 620

            Text{
                text:"O2S"
                color:started ? o2s_strokeclr : txt_clr

                anchors.centerIn: parent
                font.pointSize: font_p1Size
                font.family: font_family
            }
            MouseArea {
                id: o2sHoverArea
                anchors.fill: parent
                hoverEnabled: true
                onEntered: {
                    showProductPopup("O2S", o2s);

                }


                onExited: {
                    productPopup.visible = false
                }
            }

        }
        Loader{
            id:arrow3Loader
            sourceComponent:arrow
            anchors.left: parent.left
            anchors.margins: 975
            anchors.top:parent.top
            anchors.topMargin: 635
        }
        Rectangle{
            id:line5
            width:flowLineWidth
            height:60
            color:comp_clr
            anchors.top:parent.top
            anchors.topMargin: 650
            anchors.left:parent.left
            anchors.leftMargin: 990
        }
        Rectangle{
            id:line6
            width:50
            height:flowLineHeight
            color:comp_clr
            anchors.top:parent.top
            anchors.topMargin: 710
            anchors.left:parent.left
            anchors.leftMargin: 990
        }
        Loader{
            id:arrow4Loader
            sourceComponent:arrow
            anchors.left: parent.left
            anchors.margins: 1055
            anchors.top:parent.top
            anchors.topMargin: 724
            rotation: 180
        }
        Rectangle{
            id:line7
            width:flowLineWidth
            height:60
            color:comp_clr
            anchors.top:parent.top
            anchors.topMargin: 650
            anchors.left:parent.left
            anchors.leftMargin: 1040
        }
        Rectangle{
            id:co2s
            width:60
            height:30
            color:"transparent"
            property int sensorIndex: 4

            border.color: started ? co2s_strokeclr : rect_Color_pr_pv_sv
            anchors.left: parent.left
            anchors.margins: 1030
            anchors.top:parent.top
            anchors.topMargin: 620


            Text{
                text:"CO2S"
                color: started ? co2s_strokeclr : txt_clr
                anchors.centerIn: parent
                font.pointSize: font_p1Size
                font.family: font_family
            }
            MouseArea {
                id: co2sHoverArea
                anchors.fill: parent
                hoverEnabled: true
                onEntered: {
                    showProductPopup("CO2S", co2s);

                }


                onExited: {
                    productPopup.visible = false
                }
            }

        }
        Loader{
            id:arrow5Loader
            sourceComponent:arrow
            anchors.left: parent.left
            anchors.margins: 1060
            anchors.top:parent.top
            anchors.topMargin: 635
        }
        Rectangle{
            id:line8
            width:flowLineWidth
            height:60
            color:comp_clr
            anchors.top:parent.top
            anchors.topMargin: 650
            anchors.left:parent.left
            anchors.leftMargin: 1075
        }
        Rectangle{
            id:line9
            width:110
            height:flowLineHeight
            color:comp_clr
            anchors.top:parent.top
            anchors.topMargin: 710
            anchors.left:parent.left
            anchors.leftMargin: 1075
        }
        Rectangle{
            id:line10
            width:flowLineHeight
            height:21
            color:comp_clr
            anchors.top:parent.top
            anchors.topMargin: 690
            anchors.left:parent.left
            anchors.leftMargin: 1185
        }
        Rectangle{
            id:sv5
            width:100
            height:35
            color:"transparent"
            border.color: rect_Color_pr_pv_sv
            anchors.top:parent.top
            anchors.topMargin: 655
            anchors.left:parent.left
            anchors.leftMargin: 1140
            Text{
                id:sv5Txt
                text:"SV5"
                anchors.centerIn:parent
                color:txt_clr
                font.pointSize: font_p1Size
                font.family: font_family
            }
            MouseArea {
                id: sv5HoverArea
                anchors.fill: parent
                hoverEnabled: true
                onEntered: {
                    showProductPopup("SV1", sv5);

                }


                onExited: {
                    productPopup.visible = false
                }
            }

        }
        Rectangle{
            id:line11
            width:flowLineWidth
            height:50
            color:comp_clr
            anchors.top:parent.top
            anchors.topMargin: 605
            anchors.left:parent.left
            anchors.leftMargin: 1185
        }
        Rectangle{
            id:sv4
            width:100
            height:35
            color:"transparent"
            border.color: rect_Color_pr_pv_sv
            anchors.top:parent.top
            anchors.topMargin: 570
            anchors.left:parent.left
            anchors.leftMargin: 1140
            Text{
                id:sv4Txt
                text:"SV4"
                anchors.centerIn:parent
                color:txt_clr
                font.pointSize: font_p1Size
                font.family: font_family
            }
            MouseArea {
                id: sv4HoverArea
                anchors.fill: parent
                hoverEnabled: true
                onEntered: {
                    showProductPopup("SV1", sv4);

                }


                onExited: {
                    productPopup.visible = false
                }
            }

        }


        Rectangle{
            id:line14
            width:flowLineWidth
            height:40
            color:comp_clr
            anchors.top:parent.top
            anchors.topMargin: 530
            anchors.left:parent.left
            anchors.leftMargin: 1155
        }
        Rectangle{
            id:line15
            width:200
            height:flowLineHeight
            color:comp_clr
            anchors.top:parent.top
            anchors.topMargin: 530
            anchors.left:parent.left
            anchors.leftMargin: 955
        }
        Rectangle{
            id:line16
            width:flowLineWidth
            height:55
            color:comp_clr
            anchors.top:parent.top
            anchors.topMargin: 475
            anchors.left:parent.left
            anchors.leftMargin: 955
        }
        Rectangle{
            id:line17
            width:135
            height:flowLineHeight
            color:comp_clr
            anchors.top:parent.top
            anchors.topMargin: 475
            anchors.left:parent.left
            anchors.leftMargin: 820

        }
        Rectangle{
            id:line18
            width:flowLineWidth
            height:90
            color:comp_clr
            anchors.top:parent.top
            anchors.topMargin: 650
            anchors.left:parent.left
            anchors.leftMargin: 860
        }
        Loader{
            id:arrow6Loader
            sourceComponent:arrow
            anchors.left: parent.left
            anchors.margins: 875
            anchors.top:parent.top
            anchors.topMargin: 760
            rotation: 180
        }
        Rectangle{
            id:line19
            width:260
            height:flowLineHeight
            color:comp_clr
            anchors.top:parent.top
            anchors.topMargin: 745
            anchors.left:parent.left
            anchors.leftMargin: 860
        }
        Rectangle{
            id:line20
            width:flowLineWidth
            height:261
            color:comp_clr
            anchors.top:parent.top
            anchors.topMargin: 485
            anchors.left:parent.left
            anchors.leftMargin: 1120
        }
        Loader{
            id:arrow7Loader
            sourceComponent:arrow
            anchors.left: parent.left
            anchors.margins: 1105
            anchors.top:parent.top
            anchors.topMargin: 470
        }

        ////****************************pressureMeausrement***************************************\\
        Rectangle{
            id:pressureMeausrement
            width:180
            height:200
            radius:10
            color:subblock_clr
            opacity:0.3
            anchors.left: parent.left
            anchors.leftMargin: 1250
            anchors.top:parent.top
            anchors.topMargin: 25
        }


        Loader{
            id:p10
            //property int sensorIndex: 9

            sourceComponent: pressureSensorComp
            anchors.left:parent.left
            anchors.margins: 1300
            anchors.top:parent.top
            anchors.topMargin: 40
            Rectangle{
                color:"transparent"
                Text{
                    text:"P10"
                    color:"green"
                    anchors.top:parent.top
                    anchors.topMargin: 26
                    anchors.left:parent.left
                    anchors.leftMargin: 14
                    font.pointSize: font_p1Size
                    font.family: font_family
                }
            }
        }
        Loader{
            id:p11
            //property int sensorIndex: 10

            sourceComponent: pressureSensorComp
            anchors.left:parent.left
            anchors.margins: 1300
            anchors.top:parent.top
            anchors.topMargin: 90

            Rectangle{
                color:"transparent"
                Text{
                    text:"P11"
                    color:  "green"
                    anchors.top:parent.top
                    anchors.topMargin: 26
                    anchors.left:parent.left
                    anchors.leftMargin: 14
                    font.pointSize: font_p1Size
                    font.family: font_family
                }
            }
        }
        Loader{
            id:p12
            //property int sensorIndex: 11

            sourceComponent: pressureSensorComp
            anchors.left:parent.left
            anchors.margins: 1300
            anchors.top:parent.top
            anchors.topMargin: 140
            Rectangle{
                color:"transparent"
                Text{
                    text:"P12"
                    color: "green"
                    anchors.top:parent.top
                    anchors.topMargin: 26
                    anchors.left:parent.left
                    anchors.leftMargin: 14
                    font.pointSize: font_p1Size
                    font.family: font_family
                }
            }
        }




            property int self_view_rect_height: 50
            property bool isDetailed_SelfTestView: false
            property int noPopupCOunt:0

            Popup{
                    id:popup_selftest_view
                    width: 1920
                    height: 1080
                    visible:false
                    anchors.centerIn: parent
                    background:Rectangle{
                        color:"grey"
                        opacity:0.6
                    }
                    Rectangle{
                        id:self_test_view
                        height:920
                        width:1300
                        // radius: 10
                        color:rect_body_color
                        border.color: border_color
                        anchors.centerIn: parent


                        Column{
                            width:parent.width
                            spacing: 28
                            Rectangle{
                                height: 60
                                width: parent.width
                                color:"transparent"
                                border.color:border_color

                                Text {
                                    text: qsTr("   Self Test")
                                    font.bold: true
                                    font.pixelSize: 30
                                    color:txt_color
                                    font.family: font_family
                                    anchors.verticalCenter: parent.verticalCenter
                                }
                                Rectangle{
                                    height:50
                                    width:120
                                    anchors.verticalCenter: parent.verticalCenter
                                    anchors.right: parent.right
                                    anchors.rightMargin: 10
                                    color:"transparent"
                                    radius:5
                                    border.color:txt_color
                                    Text{
                                        text:"Skip"
                                        font.family:font_family
                                        font.pixelSize: font_size+5
                                        color:txt_color
                                        anchors.centerIn: parent
                                    }
                                    MouseArea{
                                        anchors.fill: parent
                                        onClicked:{
                                            data.sendDatatoUsb("Sfw\r")
                                            popup_selftest_view.close()
                                            ventilation_popup.open()
                                            // noOfBreaths=10;
                                            // reassign_breathBtn;
                                        }
                                    }
                                }
                            }

                            Rectangle{
                                id:self_view_initialize_rect
                                height: self_view_rect_height
                                width: parent.width
                                color:"transparent"
                                Image {
                                    visible: true
                                    source: isselftest == 0?"qrc:/Images1/timer.png":(isselftest == 1?"qrc:/Images1/process.png":(isselftest == 2?"qrc:/Images1/mark.png":""))
                                    anchors.right:parent.right
                                    anchors.rightMargin: 25
                                    anchors.verticalCenter: parent.verticalCenter
                                }
                                Text{
                                    text:"Initialize"
                                    font.family: font_family
                                    font.pixelSize: font_size+8
                                    color:txt_color
                                    anchors.left: parent.left
                                    anchors.leftMargin: 10
                                    anchors.verticalCenter: parent.verticalCenter

                                }
                                MouseArea{
                                    anchors.fill: parent
                                    onClicked:{
                                        // obj_serial.write("Sst1\r")
                                        data.sendDatatoUsb("Sst1\r");
                                        // writedata("Accept")
                                        // isbatteryEnabled=2;
                                    }
                                }

                            }
                            Rectangle{
                                id:self_view_battery_rect
                                height: self_view_rect_height
                                width: parent.width
                                color:"transparent"
                                Image {
                                    visible: true
                                    source: isbatteryEnabled == 0?"qrc:/Images1/timer.png":(isbatteryEnabled == 1?"qrc:/Images1/process.png":(isbatteryEnabled == 2?"qrc:/Images1/mark.png":(isbatteryEnabled == 3?"qrc:/Images1/cancel.png":"")))
                                    anchors.right:parent.right
                                    anchors.rightMargin: 25
                                    anchors.verticalCenter: parent.verticalCenter
                                }
                                Text{
                                    text:"Battery"

                                    font.family: font_family
                                    font.pixelSize: font_size+8
                                    color:txt_color
                                    anchors.left: parent.left
                                    anchors.leftMargin: 10
                                    anchors.verticalCenter: parent.verticalCenter

                                }

                            }
                            Rectangle{
                                id:self_view_pressure_rect
                                height: self_view_rect_height
                                width: parent.width
                                color:"transparent"
                                Image {
                                    visible: true
                                    source: ispressure1enabled == 0?"qrc:/Images1/timer.png":(ispressure1enabled == 1?"qrc:/Images1/process.png":(ispressure1enabled == 2?"qrc:/Images1/mark.png":(ispressure1enabled == 3?"qrc:/Images1/cancel.png":"")))
                                    anchors.right:parent.right
                                    anchors.rightMargin: 25
                                    anchors.verticalCenter: parent.verticalCenter
                                }
                                Text{
                                    text:"Pressure"
                                    font.family: font_family
                                    font.pixelSize: font_size+8
                                    color:txt_color
                                    anchors.left: parent.left
                                    anchors.leftMargin: 10
                                    anchors.verticalCenter: parent.verticalCenter

                                }
                            }
                            Rectangle{
                                id:self_view_close_tube_rect
                                height: self_view_rect_height
                                width: parent.width
                                color:"transparent"
                                Image {
                                    visible: true
                                    source: isclosetubeenabled == 0?"qrc:/Images1/timer.png":(isclosetubeenabled == 1?"qrc:/Images1/process.png":(isclosetubeenabled == 2?"qrc:/Images1/mark.png":""))
                                    anchors.right:parent.right
                                    anchors.rightMargin: 25
                                    anchors.verticalCenter: parent.verticalCenter
                                }

                                Text{
                                    text:"Close Tube"
                                    font.family: font_family
                                    font.pixelSize: font_size+8
                                    color:txt_color
                                    anchors.left: parent.left
                                    anchors.leftMargin: 10
                                    anchors.verticalCenter: parent.verticalCenter

                                }
                            }
                            Rectangle{
                                id:self_view_pressure2
                                height: self_view_rect_height
                                width: parent.width
                                color:"transparent"
                                Image {
                                    visible: true
                                    source: ispressure2enabled == 0?"qrc:/Images1/timer.png":(ispressure2enabled == 1?"qrc:/Images1/process.png":(ispressure2enabled == 2?"qrc:/Images1/mark.png":(ispressure2enabled == 3?"qrc:/Images1/cancel.png":"")))
                                    anchors.right:parent.right
                                    anchors.rightMargin: 25
                                    anchors.verticalCenter: parent.verticalCenter
                                }

                                Text{
                                    text:"Pressure 2"
                                    font.family: font_family
                                    font.pixelSize: font_size+8
                                    color:txt_color
                                    anchors.left: parent.left
                                    anchors.leftMargin: 10
                                    anchors.verticalCenter: parent.verticalCenter

                                }
                            }
                            Rectangle{
                                id:self_view_open_tube_rect
                                height: self_view_rect_height
                                width: parent.width
                                color:"transparent"
                                Text{
                                    text:"Open Tube"
                                    font.family: font_family
                                    font.pixelSize: font_size+8
                                    color:txt_color
                                    anchors.left: parent.left
                                    anchors.leftMargin: 10
                                    anchors.verticalCenter: parent.verticalCenter

                                }
                                Image {
                                    visible: true
                                    source: isopentubeenabled == 0?"qrc:/Images1/timer.png":(isopentubeenabled == 1?"qrc:/Images1/process.png":(isopentubeenabled == 2?"qrc:/Images1/mark.png":""))
                                    anchors.right:parent.right
                                    anchors.rightMargin: 25
                                    anchors.verticalCenter: parent.verticalCenter
                                }
                            }
                            Rectangle{
                                id:self_view_flowsensor
                                height: self_view_rect_height
                                width: parent.width
                                color:"transparent"
                                Text{
                                    text:"Flow Sensor"
                                    font.family: font_family
                                    font.pixelSize: font_size+8
                                    color:txt_color
                                    anchors.left: parent.left
                                    anchors.leftMargin: 10
                                    anchors.verticalCenter: parent.verticalCenter

                                }
                                Image {
                                    visible: true
                                    source: isflowsensorenabled == 0?"qrc:/Images1/timer.png":(isflowsensorenabled == 1?"qrc:/Images1/process.png":(isflowsensorenabled == 2?"qrc:/Images1/mark.png":""))
                                    anchors.right:parent.right
                                    anchors.rightMargin: 25
                                    anchors.verticalCenter: parent.verticalCenter
                                }

                            }
                            Rectangle{
                                id:self_view_beep_rect
                                height: self_view_rect_height
                                width: parent.width
                                color:"transparent"
                                Text{
                                    text:"Beep"
                                    font.family: font_family
                                    font.pixelSize: font_size+8
                                    color:txt_color
                                    anchors.left: parent.left
                                    anchors.leftMargin: 10
                                    anchors.verticalCenter: parent.verticalCenter

                                }
                                Image {
                                    visible: true
                                    source: isbeepenabled == 0?"qrc:/Images1/timer.png":(isbeepenabled == 1?"qrc:/Images1/process.png":(isbeepenabled == 2?"qrc:/Images1/mark.png":""))
                                    anchors.right:parent.right
                                    anchors.rightMargin: 25
                                    anchors.verticalCenter: parent.verticalCenter
                                }
                            }
                            Rectangle{
                                id:self_view_gas_calibration_rect
                                height: self_view_rect_height
                                width: parent.width
                                color:"transparent"
                                Text{
                                    text:"Calibration"
                                    font.family: font_family
                                    font.pixelSize: font_size+8
                                    color:txt_color
                                    anchors.left: parent.left
                                    anchors.leftMargin: 10
                                    anchors.verticalCenter: parent.verticalCenter

                                }
                                Image {
                                    visible: true
                                    source: iscalibrationenabled == 0?"qrc:/Images1/timer.png":(iscalibrationenabled == 1?"qrc:/Images1/process.png":(iscalibrationenabled == 2?"qrc:/Images1/mark.png":""))
                                    anchors.right:parent.right
                                    anchors.rightMargin: 25
                                    anchors.verticalCenter: parent.verticalCenter
                                }
                            }
                            Rectangle{
                                id:self_view_gas_connectlung_rect
                                height: self_view_rect_height
                                width: parent.width
                                color:"transparent"
                                Text{
                                    text:"Connect Lung"
                                    font.family: font_family
                                    font.pixelSize: font_size+8
                                    color:txt_color
                                    anchors.left: parent.left
                                    anchors.leftMargin: 10
                                    anchors.verticalCenter: parent.verticalCenter

                                }
                                Image {
                                    visible: true
                                    source: isconnectlungenabled == 0?"qrc:/Images1/timer.png":(isconnectlungenabled == 1?"qrc:/Images1/process.png":(isconnectlungenabled == 2?"qrc:/Images1/mark.png":""))
                                    anchors.right:parent.right
                                    anchors.rightMargin: 25
                                    anchors.verticalCenter: parent.verticalCenter
                                }
                            }
                            Rectangle{
                                id:self_view_leaktest_rect
                                height: self_view_rect_height
                                width: parent.width
                                color:"transparent"
                                Text{
                                    text:"Leak Test"
                                    font.family: font_family
                                    font.pixelSize: font_size+8
                                    color:txt_color
                                    anchors.left: parent.left
                                    anchors.leftMargin: 10
                                    anchors.verticalCenter: parent.verticalCenter

                                }
                                Image {
                                    visible: true
                                    source: isLeaktest_enable == 0?"qrc:/Images1/timer.png":(isLeaktest_enable == 1?"qrc:/Images1/process.png":(isLeaktest_enable == 2?"qrc:/Images1/mark.png":""))
                                    anchors.right:parent.right
                                    anchors.rightMargin: 25
                                    anchors.verticalCenter: parent.verticalCenter
                                }
                            }
                        }

                        Rectangle{//battery status
                            id:battery_main
                            height: parent.height-200
                            width: parent.width
                            color: "transparent"
                            anchors.centerIn: parent
                            visible: isbatteryEnabled==1?true:false


                            Rectangle{
                                height: selfScreenHeight
                                width: selfScreenWidth
                                anchors.centerIn: parent
                                color: rect_main_color
                                border.color: border_color

                                Rectangle{
                                    height: 65
                                    width: parent.width
                                    anchors.top: parent.top
                                    color: "transparent"
                                    border.color: border_color
                                    Text {
                                        text: "BATTERY STATUS"
                                        color:txt_color
                                        font.bold: true
                                        font.pixelSize:font_size_selftest
                                        anchors.left: parent.left
                                        anchors.verticalCenter: parent.verticalCenter
                                        anchors.leftMargin: 20
                                    }

                                }
                                Column{
                                    anchors.top: parent.top
                                    anchors.topMargin: 80
                                    anchors.left: parent.left
                                    anchors.leftMargin: 10
                                    spacing:25
                                Text{
                                    text:mainpowermessage
                                    color: txt_color
                                    font.pointSize:20
                                    font.family: "UBUNTU"
                                }
                                Text{
                                    text:ch_mainpower_message
                                    color: txt_color
                                    font.pointSize:20
                                    font.family: "UBUNTU"
                                }
                                Text{
                                    text:ch_batter2charging_message
                                    color: txt_color
                                    font.pointSize:20
                                    font.family: "UBUNTU"
                                }
                                Text{
                                    text:ch_batter1charging_message
                                    color: txt_color
                                    font.pointSize:20
                                    font.family: "UBUNTU"
                                }
                                Text{
                                    text:battery1_errormessage
                                    color: txt_color
                                    font.pointSize:20
                                    font.family: "UBUNTU"
                                }
                                Text{
                                    text:battery2_errormessage
                                    color: txt_color
                                    font.pointSize:20
                                    font.family: "UBUNTU"
                                }
                                Text{
                                    text:battery_less_20
                                    color: txt_color
                                    font.pointSize:20
                                    font.family: "UBUNTU"
                                }
                                Text{
                                    text:morethan255percentage1
                                    color: txt_color
                                    font.pointSize:20
                                    font.family: "UBUNTU"
                                }
                                Text{
                                    text:morethan255percentage2
                                    color: txt_color
                                    font.pointSize:20
                                    font.family: "UBUNTU"
                                }
                                }

                                Rectangle
                                {
                                    height:selfTest_height
                                    width:parent.width
                                    color:"transparent"
                                    anchors.bottom: parent.bottom
                                    Row{
                                        spacing:40
                                        anchors.horizontalCenter: parent.horizontalCenter

                                        Rectangle{
                                            height: selfTest_btn_height
                                            width: selfTest_btn_width
                                            radius: 15
                                            color: rect_body_color
                                            border.color: border_color

                                            Text{
                                                text:(selfstartstage==1 &&startCountoAccept==false)?"Accept":("Accept("+timer_count_forAccept+")")
                                                font.pixelSize:font_size_selftest-5
                                                anchors.centerIn: parent
                                                font.family: font_family
                                                color:txt_color
                                            }
                                            MouseArea{
                                                anchors.fill: parent
                                                onClicked: {
                                                    isbatteryEnabled=2;
                                                    selfstartstage=2;
                                                    changestage();
                                                    writedata("Accept")
                                                }
                                            }
                                        }

                                        Rectangle{
                                            height: selfTest_btn_height
                                            width: selfTest_btn_width
                                            radius: 15
                                            color: rect_body_color
                                            border.color: border_color

                                            Text{
                                                text:"Cancel"
                                                font.pixelSize:font_size_selftest-5
                                                anchors.centerIn: parent
                                                font.family: font_family
                                                color:txt_color
                                            }

                                        }

                                        Rectangle{
                                            height: selfTest_btn_height
                                            width: selfTest_btn_width
                                            radius: 15
                                            color: rect_body_color
                                            border.color: border_color


                                            Text{
                                                text:"Stop"
                                                font.pixelSize:font_size_selftest-5
                                                anchors.centerIn: parent
                                                font.family: font_family
                                                color:txt_color
                                            }
                                            MouseArea{
                                                anchors.fill: parent
                                                onClicked:{
                                                    console.log("Failure in Battery Stage")

                                                    writedata("Stop")
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                        }


                        Rectangle{//close tube
                            id:close_tube_main
                            height: parent.height-200
                            width: parent.width
                            color: "transparent"
                            anchors.centerIn: parent
                            visible: isclosetubeenabled==1?true:false

                            Rectangle{
                                id:close_tube_rect
                                height: selfScreenHeight
                                width: selfScreenWidth
                                anchors.centerIn: parent
                                color: rect_main_color
                                border.color: border_color

                                Rectangle{
                                    height: 65
                                    width: parent.width
                                    anchors.top: parent.top
                                    color: "transparent"
                                    border.color: border_color
                                    Text {
                                        text: "CLOSE TUBE"
                                        color:txt_color
                                        font.bold: true
                                        font.pixelSize:font_size_selftest
                                        anchors.left: parent.left
                                        anchors.verticalCenter: parent.verticalCenter
                                        anchors.leftMargin: 20
                                    }

                                }
                                Rectangle{
                                    id:selft_start_rect_closetube
                                    height: 70
                                    width: 180
                                    radius: 15
                                    anchors.centerIn: parent
                                    color:rect_main_color
                                    border.color: border_color
                                    visible: false
                                    Text {
                                        text: qsTr("START")
                                        color:txt_color
                                        font.bold: true
                                        font.pixelSize:font_size_selftest+5
                                        anchors.centerIn: parent
                                        font.family: font_family

                                    }
                                    MouseArea{
                                        anchors.fill: parent
                                        onClicked:{
                                            writedata("Accept")

                                        }
                                    }
                                }
                                Text {
                                    id:closetube_message
                                    text: status_text
                                    font.family: font_family
                                    visible: false
                                    color:"green"
                                    anchors.top: selft_start_rect_closetube.bottom
                                    anchors.topMargin: 10
                                    anchors.horizontalCenter: selft_start_rect_closetube.horizontalCenter
                                    font.pixelSize: 25
                                    font.bold: true

                                }
                                Image{
                                    source:"qrc:/Images1/CloseTube.png"
                                    height:300
                                    width:450
                                    anchors.centerIn: parent
                                }

                                Rectangle
                                {
                                    height:selfTest_height
                                    width:parent.width
                                    color:"transparent"
                                    anchors.bottom: parent.bottom
                                    Row{
                                        spacing:40
                                        anchors.horizontalCenter: parent.horizontalCenter

                                        Rectangle{
                                            id:close_tube_accept_btn
                                            height: selfTest_btn_height
                                            width: selfTest_btn_width
                                            radius: 15
                                            color: rect_body_color
                                            border.color: border_color

                                            Text{
                                                text:(selfstartstage==3 &&startCountoAccept==false)?"Accept":("Accept("+timer_count_forAccept+")")
                                                font.pixelSize:font_size_selftest-5
                                                anchors.centerIn: parent
                                                font.family: font_family
                                                color:txt_color
                                            }
                                            MouseArea{
                                                anchors.fill: parent
                                                onClicked: {
                                                    isclosetubeenabled=2;
                                                    selfstartstage=4;
                                                    changestage();
                                                    writedata("Accept")

                                                }
                                            }
                                        }

                                        Rectangle{
                                            id:close_tube_cancel_btn
                                            height: selfTest_btn_height
                                            width: selfTest_btn_width
                                            radius: 15
                                            color: rect_body_color
                                            border.color: border_color

                                            Text{
                                                text:"Cancel"
                                                font.pixelSize:font_size_selftest-5
                                                anchors.centerIn: parent
                                                font.family: font_family
                                                color:txt_color
                                            }

                                        }

                                        Rectangle{
                                            id:close_tube_stop_btn
                                            height: selfTest_btn_height
                                            width: selfTest_btn_width
                                            radius: 15
                                            color: rect_body_color
                                            border.color: border_color


                                            Text{
                                                text:"Stop"
                                                font.pixelSize:font_size_selftest-5
                                                anchors.centerIn: parent
                                                font.family: font_family
                                                color:txt_color
                                            }
                                        }
                                    }
                                }
                            }
                        }

                        Rectangle{//open tube
                            id:opentube_main
                            height: parent.height-200
                            width: parent.width
                            color: "transparent"
                            anchors.centerIn: parent
                            visible: isopentubeenabled==1?true:false
                            Rectangle{
                                id:opentube_rect
                                height: selfScreenHeight
                                width: selfScreenWidth
                                anchors.centerIn: parent
                                color: rect_main_color
                                border.color: border_color

                                Rectangle{
                                    height: 65
                                    width: parent.width
                                    anchors.top: parent.top
                                    color: "transparent"
                                    border.color: border_color
                                    Text {
                                        text: "OPEN TUBE"
                                        color:txt_color
                                        font.bold: true
                                        font.pixelSize:font_size_selftest
                                        anchors.left: parent.left
                                        anchors.verticalCenter: parent.verticalCenter
                                        anchors.leftMargin: 20
                                    }

                                }
                                Rectangle{
                                    id:selft_start_rect_openTube
                                    height: 70
                                    width: 180
                                    radius: 15
                                    anchors.centerIn: parent
                                    color:rect_main_color
                                    border.color: border_color
                                    visible: false

                                    Text {
                                        text: qsTr("START")
                                        color:txt_color
                                        font.bold: true
                                        font.pixelSize:font_size_selftest+5
                                        anchors.centerIn: parent
                                        font.family: font_family
                                    }
                                    MouseArea{
                                        anchors.fill: parent
                                        onClicked:{

                                        }
                                    }

                                }

                                Image{
                                    source:"qrc:/Images1/openTube.png"
                                    height:300
                                    width:450
                                    anchors.centerIn: parent
                                }

                                Text {
                                    id:opentube_message
                                    text: status_text
                                    font.family: font_family
                                    color:"green"
                                    visible:false
                                    anchors.top: selft_start_rect_openTube.bottom
                                    anchors.topMargin: 10
                                    anchors.horizontalCenter: selft_start_rect_openTube.horizontalCenter
                                    font.pixelSize: 25
                                    font.bold: true

                                }

                                Rectangle
                                {
                                    height:selfTest_height
                                    width:parent.width
                                    color:"transparent"
                                    anchors.bottom: parent.bottom
                                    Row{
                                        spacing:40
                                        anchors.horizontalCenter: parent.horizontalCenter

                                        Rectangle{
                                            id:opentube_accept_btn
                                            height: selfTest_btn_height
                                            width: selfTest_btn_width
                                            radius: 15
                                            color: rect_body_color
                                            border.color: border_color

                                            Text{
                                                text:(selfstartstage==5 &&startCountoAccept==false)?"Accept":("Accept ("+timer_count_forAccept+")")
                                                font.pixelSize:font_size_selftest-5
                                                anchors.centerIn: parent
                                                font.family: font_family
                                                color:txt_color
                                            }
                                            MouseArea{
                                                anchors.fill: parent
                                                onClicked: {
                                                    isopentubeenabled=2;
                                                    selfstartstage=6;
                                                    changestage();
                                                    writedata("Accept")

                                                }

                                            }


                                        }

                                        Rectangle{
                                            id:opentube_cancel_btn
                                            height: selfTest_btn_height
                                            width: selfTest_btn_width
                                            radius: 15
                                            color: rect_body_color
                                            border.color: border_color

                                            Text{
                                                text:"Cancel"
                                                font.pixelSize:font_size_selftest-5
                                                anchors.centerIn: parent
                                                font.family: font_family
                                                color:txt_color
                                            }

                                        }

                                        Rectangle{
                                            id:opentube_stop_btn
                                            height: selfTest_btn_height
                                            width: selfTest_btn_width
                                            radius: 15
                                            color: rect_body_color
                                            border.color: border_color


                                            Text{
                                                text:"Stop"
                                                font.pixelSize:font_size_selftest-5
                                                anchors.centerIn: parent
                                                font.family: font_family
                                                color:txt_color
                                            }

                                        }
                                    }
                                }
                            }
                        }

                        Rectangle{//connect lung
                            id:connectlung_main
                            height: parent.height-200
                            width: parent.width
                            color: "transparent"
                            anchors.centerIn: parent
                            visible: isconnectlungenabled==1?true:false
                            Rectangle{
                                id:connectlung_rect
                                height: selfScreenHeight
                                width: selfScreenWidth
                                anchors.centerIn: parent
                                color: rect_main_color
                                border.color: border_color

                                Rectangle{
                                    height: 65
                                    width: parent.width
                                    anchors.top: parent.top
                                    color: "transparent"
                                    border.color: border_color
                                    Text {
                                        text: "CONNECT LUNG"
                                        color:txt_color
                                        font.bold: true
                                        font.pixelSize:font_size_selftest
                                        anchors.left: parent.left
                                        anchors.verticalCenter: parent.verticalCenter
                                        anchors.leftMargin: 20
                                    }

                                }
                                Rectangle{
                                    height: 70
                                    width: 180
                                    radius: 15
                                    anchors.centerIn: parent
                                    color:rect_main_color
                                    border.color: border_color
                                    visible: false
                                    Text {
                                        text: qsTr("START")
                                        color:txt_color
                                        font.bold: true
                                        font.pixelSize:font_size_selftest+5
                                        anchors.centerIn: parent
                                        font.family: font_family

                                    }
                                    MouseArea{
                                        anchors.fill: parent
                                        onClicked:{
                                            obj_serial.write("SPass\r")
                                        }
                                    }
                                }
                                Text {
                                    id:connectLung_message
                                    text: status_text
                                    font.family: font_family
                                    color:"green"
                                    anchors.top: selft_start_rect_closetube.bottom
                                    anchors.topMargin: 10
                                    anchors.horizontalCenter: selft_start_rect_closetube.horizontalCenter
                                    font.pixelSize: 25
                                    font.bold: true
                                    visible:false


                                }
                                Image{
                                    source:"qrc:/Images1/CloseTube.png"
                                    height:300
                                    width:450
                                    anchors.centerIn: parent
                                }
                                Rectangle
                                {
                                    height:selfTest_height
                                    width:parent.width
                                    color:"transparent"
                                    anchors.bottom: parent.bottom
                                    Row{
                                        spacing:40
                                        anchors.horizontalCenter: parent.horizontalCenter

                                        Rectangle{
                                            id:connectlung_accept_btn
                                            height: selfTest_btn_height
                                            width: selfTest_btn_width
                                            radius: 15
                                            color: rect_body_color
                                            border.color: border_color

                                             Text{
                                                text:(selfstartstage==9 &&startCountoAccept==false)?"Accept":("Accept ("+timer_count_forAccept+")")
                                                font.pixelSize:font_size_selftest-5
                                                anchors.centerIn: parent
                                                font.family: font_family
                                                color:txt_color
                                            }

                                            MouseArea{
                                                anchors.fill: parent
                                                onClicked: {
                                                    isconnectlungenabled=2;
                                                    selfstartstage=10;
                                                    changestage();
                                                    writedata("Accept")
                                                }
                                            }
                                        }

                                        Rectangle{
                                            id:connectlung_cancel_btn
                                            height: selfTest_btn_height
                                            width: selfTest_btn_width
                                            radius: 15
                                            color: rect_body_color
                                            border.color: border_color

                                            Text{
                                                text:"Cancel"
                                                font.pixelSize:font_size_selftest-5
                                                anchors.centerIn: parent
                                                font.family: font_family
                                                color:txt_color
                                            }

                                        }

                                        Rectangle{
                                            id:connectlung_stop_btn
                                            height: selfTest_btn_height
                                            width: selfTest_btn_width
                                            radius: 15
                                            color: rect_body_color
                                            border.color: border_color


                                            Text{
                                                text:"Stop"
                                                font.pixelSize:font_size_selftest-5
                                                anchors.centerIn: parent
                                                font.family: font_family
                                                color:txt_color
                                            }

                                        }
                                    }
                                }
                            }
                        }

                        Rectangle{//beep
                            id:beep_main
                            height: parent.height-200
                            width: parent.width
                            color: "transparent"
                            anchors.centerIn: parent
                            visible: isbeepenabled==1?true:false
                            Rectangle{
                                id:beep_rect
                                height: selfScreenHeight
                                width: selfScreenWidth
                                anchors.centerIn: parent
                                color: rect_main_color
                                border.color: border_color

                                Rectangle{
                                    height: 65
                                    width: parent.width
                                    anchors.top: parent.top
                                    color: "transparent"
                                    border.color: border_color
                                    Text {
                                        text: "BEEP"
                                        color:txt_color
                                        font.bold: true
                                        font.pixelSize:font_size_selftest
                                        anchors.left: parent.left
                                        anchors.verticalCenter: parent.verticalCenter
                                        anchors.leftMargin: 20
                                    }

                                }
                                Rectangle{
                                    height: 70
                                    width: 180
                                    radius: 15
                                    anchors.centerIn: parent
                                    color:rect_main_color
                                    border.color: border_color
                                    visible: false
                                    Text {
                                        text: qsTr("START")
                                        color:txt_color
                                        font.bold: true
                                        font.pixelSize:font_size_selftest+5
                                        anchors.centerIn: parent
                                        font.family: font_family

                                    }
                                    MouseArea{
                                        anchors.fill: parent
                                        onClicked:{
                                            obj_serial.write("SPass\r")

                                        }
                                    }


                                }

                                Image{
                                    height:120
                                    width:120
                                    source:"qrc:/Images1/volume-up.png"
                                    anchors.centerIn: parent
                                }

                                Rectangle
                                {
                                    height:selfTest_height
                                    width:parent.width
                                    color:"transparent"
                                    anchors.bottom: parent.bottom
                                    visible: /*isDetailed_SelfTestView*/ true
                                    Row{
                                        spacing:40
                                        anchors.horizontalCenter: parent.horizontalCenter

                                        Rectangle{
                                            id:beep_accept_btn
                                            height: selfTest_btn_height
                                            width: selfTest_btn_width
                                            radius: 15
                                            color: rect_body_color
                                            border.color: border_color

                                            Text{
                                                text:(isbeepenabled==7 &&startCountoAccept==false)?"Accept":("Accept")
                                                font.pixelSize:font_size_selftest-5
                                                anchors.centerIn: parent
                                                font.family: font_family
                                                color:txt_color
                                            }
                                            MouseArea{
                                                anchors.fill: parent
                                                onClicked: {
                                                    isbeepenabled=2;
                                                    selfstartstage=8;
                                                    changestage();
                                                    writedata("Accept")
                                                }

                                            }

                                        }

                                        Rectangle{
                                            id:beep_cancel_btn
                                            height: selfTest_btn_height
                                            width: selfTest_btn_width
                                            radius: 15
                                            color: rect_body_color
                                            border.color: border_color

                                            Text{
                                                text:"Cancel"
                                                font.pixelSize:font_size_selftest-5
                                                anchors.centerIn: parent
                                                font.family: font_family
                                                color:txt_color
                                            }

                                        }

                                        Rectangle{
                                            id:beep_stop_btn
                                            height: selfTest_btn_height
                                            width: selfTest_btn_width
                                            radius: 15
                                            color: rect_body_color
                                            border.color: border_color


                                            Text{
                                                text:"Stop"
                                                font.pixelSize:font_size_selftest-5
                                                anchors.centerIn: parent
                                                font.family: font_family
                                                color:txt_color
                                            }

                                        }
                                    }
                                }
                            }
                        }

                        Rectangle{//Calibration
                            id:calibration_rect_main
                            height: parent.height-200
                            width: parent.width
                            color: "transparent"
                            anchors.centerIn: parent
                            visible: iscalibrationenabled==1?true:false
                            Rectangle{
                                height: selfScreenHeight
                                width: selfScreenWidth
                                anchors.centerIn: parent
                                color: rect_main_color
                                border.color: border_color

                                Rectangle{
                                    height: 65
                                    width: parent.width
                                    anchors.top: parent.top
                                    color: "transparent"
                                    border.color: border_color
                                    Text {
                                        text: "Calibration"
                                        color:txt_color
                                        font.bold: true
                                        font.pixelSize:font_size_selftest
                                        anchors.left: parent.left
                                        anchors.verticalCenter: parent.verticalCenter
                                        anchors.leftMargin: 20
                                    }

                                }
                                Rectangle{
                                    height: 70
                                    width: 180
                                    radius: 15
                                    anchors.centerIn: parent
                                    color:rect_main_color
                                    border.color: border_color
                                    visible: false
                                    Text {
                                        text: qsTr("START")
                                        color:txt_color
                                        font.bold: true
                                        font.pixelSize:font_size_selftest+5
                                        anchors.centerIn: parent
                                        font.family: font_family

                                    }
                                    MouseArea{
                                        anchors.fill: parent
                                        onClicked:{
                                            obj_serial.write("SPass\r")

                                        }
                                    }


                                }




                                Image{
                                    height:120
                                    width:120
                                    // source:"qrc:/Images1/volume-up.png"
                                    anchors.centerIn: parent
                                }

                                Text{
                                    id:callibration_workingtxt
                                    text:"Working :"
                                    color:txt_color
                                    font.bold: true
                                    font.family:font_family
                                    font.pixelSize:font_size_selftest
                                    anchors.horizontalCenter: parent.horizontalCenter
                                    anchors.top: parent.top
                                    anchors.topMargin: 300
                                }

                                Label{
                                    id:calibration_workingLabel
                                    text:callibration_working
                                    color:txt_color
                                    font.family:font_family
                                    font.pixelSize:font_size_selftest
                                    anchors.left: parent.left
                                    anchors.leftMargin: 550
                                    anchors.top: parent.top
                                    anchors.topMargin: 300

                                }

                                Text{
                                    id:callibration_notworking_text
                                    text:"Not Working :"
                                    color:txt_color
                                    font.bold: true
                                    font.family:font_family
                                    font.pixelSize:font_size_selftest
                                    anchors.horizontalCenter: parent.horizontalCenter
                                    anchors.top: parent.top
                                    anchors.topMargin: 350

                                }
                                Label{
                                    id:callibration_notworkinglabel
                                    text:callibration_not_working
                                    color:txt_color
                                    font.family:font_family
                                    font.pixelSize:font_size_selftest
                                    anchors.left: parent.left
                                    anchors.leftMargin: 580
                                    anchors.top: parent.top
                                    anchors.topMargin: 350

                                }

                                Rectangle
                                {
                                    height:selfTest_height
                                    width:parent.width
                                    color:"transparent"
                                    anchors.bottom: parent.bottom
                                    visible: /*isDetailed_SelfTestView*/ true
                                    Row{
                                        spacing:40
                                        anchors.horizontalCenter: parent.horizontalCenter

                                        Rectangle{
                                            height: selfTest_btn_height
                                            width: selfTest_btn_width
                                            radius: 15
                                            color: rect_body_color
                                            border.color: border_color
                                            Text{
                                                text:(iscalibrationenabled==8 &&startCountoAccept==false)?"Accept":("Accept ")
                                                font.pixelSize:font_size_selftest-5
                                                anchors.centerIn: parent
                                                font.family: font_family
                                                color:txt_color
                                            }
                                            MouseArea{
                                                anchors.fill: parent
                                                onClicked: {
                                                    iscalibrationenabled=2;
                                                    selfstartstage=9;
                                                    changestage();
                                                    writedata("Accept")
                                                }
                                            }

                                        }

                                        Rectangle{
                                            height: selfTest_btn_height
                                            width: selfTest_btn_width
                                            radius: 15
                                            color: rect_body_color
                                            border.color: border_color

                                            Text{
                                                text:"Cancel"
                                                font.pixelSize:font_size_selftest-5
                                                anchors.centerIn: parent
                                                font.family: font_family
                                                color:txt_color
                                            }

                                        }

                                        Rectangle{
                                            height: selfTest_btn_height
                                            width: selfTest_btn_width
                                            radius: 15
                                            color: rect_body_color
                                            border.color: border_color


                                            Text{
                                                text:"Stop"
                                                font.pixelSize:font_size_selftest-5
                                                anchors.centerIn: parent
                                                font.family: font_family
                                                color:txt_color
                                            }

                                        }
                                    }
                                }
                            }
                        }

                        Rectangle{//self test
                            id:selftestcompleted_main
                            height: parent.height-200
                            width: parent.width
                            color: "transparent"
                            anchors.centerIn: parent
                            visible: isselftestcompletedenabled
                            Rectangle{
                                id:selftestcompleted_rect

                                height: selfScreenHeight
                                width: selfScreenWidth
                                anchors.centerIn: parent
                                color: rect_main_color
                                border.color: border_color

                                Text{
                                    text:"Self test Completed"
                                    anchors.centerIn: parent
                                    font.family: font_family
                                    font.pixelSize: 30
                                    color: txt_color
                                }

                                Rectangle
                                {
                                    height:selfTest_height
                                    width:parent.width
                                    color:"transparent"
                                    anchors.bottom: parent.bottom
                                    Row{
                                        spacing:40
                                        anchors.horizontalCenter: parent.horizontalCenter

                                        Rectangle{
                                            id:selftestcompleted_accept_btn
                                            height: selfTest_btn_height
                                            width: selfTest_btn_width
                                            radius: 15
                                            color: rect_body_color
                                            border.color: border_color

                                            Text{
                                                text:"Accept"
                                                font.pixelSize:font_size_selftest-5
                                                anchors.centerIn: parent
                                                font.family: font_family
                                                color:txt_color
                                            }
                                            MouseArea{
                                                anchors.fill: parent
                                                onClicked:{
                                                    // self_test_view=false
                                                   popup_selftest_view.close()
                                                }
                                            }

                                        }

                                        Rectangle{
                                            id:selftestcompleted_cancel_btn
                                            height: selfTest_btn_height
                                            width: selfTest_btn_width
                                            radius: 15
                                            color: rect_body_color
                                            border.color: border_color

                                            Text{
                                                text:"Cancel"
                                                font.pixelSize:font_size_selftest-5
                                                anchors.centerIn: parent
                                                font.family: font_family
                                                color:txt_color
                                            }

                                        }

                                        Rectangle{
                                             id:selftestcompleted_stop_btn
                                            height: selfTest_btn_height
                                            width: selfTest_btn_width
                                            radius: 15
                                            color: rect_body_color
                                            border.color: border_color


                                            Text{
                                                text:"Stop"
                                                font.pixelSize:font_size_selftest-5
                                                anchors.centerIn: parent
                                                font.family: font_family
                                                color:txt_color
                                            }

                                        }
                                    }
                                }
                            }
                        }
                    }

                }    property int notify_data_to_excel:0


    }

    Connections {
        target: data

        onSelfTestStarted: {
                isselftest = 2;

            writedata("Accept");



            }

onBatteryTestPassed:{
console.log("battery Started signal received");
isbatteryEnabled=2

writedata("Accept");

}

onPressureTestPassed:{
    ispressure1enabled=2
    writedata("Accept");


}
        onCloseTubeInstruction: {
            console.log("Close tube instruction received");
            isclosetubeenabled=2
            writedata("Accept");

        }

onPacket2TestPassed:{
    console.log("packet2 recived");
    ispressure2enabled=2
    writedata("Accept");

}
        onOpenTubeInstruction: {
            console.log("Open tube instruction received");
            isopentubeenabled=2
            writedata("Accept");
        }
onFlowSensorStatus:{
  isflowsensorenabled=2
    writedata("Accept");

}
onBuzzerInstruction:{
    isbeepenabled=2
    writedata("Accept");

}
onGasAnalyzerStatus:{
    iscalibrationenabled=2
    writedata("Accept");


}
onTestLungInstruction:{
    isconnectlungenabled=2
    writedata("Accept");

}
onLeakTestStatus:{
    isLeaktest_enable=2
    writedata("Accept");

}
        onSelfTestCompleted: {
            console.log("Self-test completed received");
            isselftestcompletedenabled = 1;  // or any other related property
        }
    }
    Rectangle {
        id: productPopup
        visible: false
        color: "#1e293b"
        border.color: "white"
        border.width: 0.5
        opacity: 0.8
        radius: 8
        z: 9999


        implicitWidth: productDetailsColumn.implicitWidth + 20
        implicitHeight: productDetailsColumn.implicitHeight + 20

        Column {
            id: productDetailsColumn
            anchors.margins: 10
            anchors.fill: parent
            spacing: 6
        }
    }
}


}




// if (myModel.count > 0) {
//     var lastRow = myModel.get(myModel.count - 1);

//     // Don't insert if it's empty (or customize this check)
//     if (lastRow.Product_name !== "" && lastRow.Quantity !== "" && lastRow.Cost !== "" && lastRow.Total !== "") {
//         var success = DataBase.insertRow(
//             lastRow.Product_name,
//             lastRow.Quantity,
//             lastRow.Cost,
//             lastRow.Total
//         );
//         console.log("Inserted row with Id", lastRow.Id, ":", success);
//     } else {
//         console.warn("Last row is incomplete. Not saving to database.");
//     }
// }

// var nextId = 1;
// if (myModel.count > 0) {
//     var lastRow = myModel.get(myModel.count - 1);
//     nextId = lastRow.Id + 1;
// }

// myModel.append({
//     Id: nextId,
//     Product_name: "",
//     Quantity: "",
//     Cost: "",
//     Total: ""
// });
