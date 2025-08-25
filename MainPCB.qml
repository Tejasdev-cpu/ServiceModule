import QtQuick 2.15
import QtQuick.Controls 2.4
import QtQuick.Shapes 1.15

Item
{
    property color pcb_color: "#4169e1"
    property int pcba_txt_size: 15
    property color pcba_txt_color: "white"
    property string font_family: "calibri"

    property real comp_width: 100
    property real comp_height: 50
    property int text_size:10
    property color line_color: "#228b22"
    property color pv_lineColor: "yellow"
    property color sv_lineColor: "orange"
    property color p160_lineColor: "red"
    property color p100_lineColor: "darkBlue"
    property color p10_lineColor: "darkGreen"
    property string txt_clr: "#4169e1"
    property real font_p1Size: 9

    Component.onCompleted:
    {
        popup.visible=true
    }

    Component
    {
        id:arrow
        Shape
        {
            anchors.centerIn:parent
            ShapePath
            {
                fillColor: "#228b22"
                strokeColor: "#228b22"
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
    Component{
        id:rect
        Item {
            Shape {
                anchors.centerIn:parent
                ShapePath {
                    fillColor: "transparent"
                    strokeColor: "#4169e1"
                    strokeWidth: 2
                    startX: 0
                    startY: 10
                    PathLine { x: 0; y: 10 }
                    PathLine{x:40;y:10}
                    PathLine{x:40;y:60}
                    PathLine { x: 0; y: 60 }
                }
            }
        }
    }
    Component{
        id:pressureSensorComp
        Shape {
            anchors.centerIn:parent
            ShapePath {
                fillColor: "transparent"
                strokeColor: "#4169e1"
                strokeWidth: 2
                startX: 10
                startY: 50
                PathLine { x: 10; y: 50 }
                PathLine{x:10;y:20}
                PathLine{x:40;y:20}
                PathLine{x:40;y:50}
                PathLine { x: 10; y: 50 }
                strokeStyle: ShapePath.DashLine
                dashPattern: [1,2]
            }
        }
    }


    Item{
        width:1910
        height:1060
        Popup{
            id:popup
            x:310
            y:100
            width: 980
            height: 600
            visible: false

            background: Rectangle{

                color:"black"
                opacity:0.7
}
            Rectangle{
                id:main_PCB1
                width:220
                height: 70
                color:"transparent"
                border.color:pcb_color
                anchors.centerIn: parent
                border.width:2
                Text{
                    text:"Main Controller PCB"
                    anchors.centerIn: parent
                    font.pointSize:pcba_txt_size
                    font.family:font_family
                    color:pcba_txt_color
                }
            }
            Column{
                spacing:50
                anchors.left:parent.left
                anchors.leftMargin: 20
                anchors.top:parent.top
                anchors.topMargin: 50
                Row{
                    spacing: 10

                    Rectangle{
                        id:pv1
                        width:100
                        height:50
                        radius:40
                        color:"transparent"
                        border.color:pcb_color

                        Text{
                            text:"PV1"
                            anchors.centerIn: parent
                            font.pointSize:text_size
                            font.family:font_family
                            color:pcba_txt_color
                        }
                    }
                    Rectangle{
                        id:pv2
                        width:100
                        height:50
                        radius:40
                        color:"transparent"
                        border.color:pcb_color

                        Text{
                            text:"PV2"
                            anchors.centerIn: parent
                            font.pointSize:text_size
                            font.family:font_family
                            color:pcba_txt_color
                        }
                    }
                    Row{
                        spacing:140
                        Rectangle{
                            id:pv3
                            width:100
                            height:50
                            radius:40
                            color:"transparent"
                            border.color:pcb_color

                            Text{
                                text:"PV3"
                                anchors.centerIn: parent
                                font.pointSize:text_size
                                font.family:font_family
                                color:pcba_txt_color
                            }
                        }
                        Rectangle{
                            id:ppr1
                            width:100
                            height:50
                            radius:40
                            color:"transparent"
                            border.color:pcb_color

                            Text{
                                text:"PPR1"
                                anchors.centerIn: parent
                                font.pointSize:text_size
                                font.family:font_family
                                color:pcba_txt_color
                            }
                        }
                    }

                }
                Row{
                    spacing: 10

                    Rectangle{
                        id:sv1
                        width:100
                        height:50
                        radius:40
                        color:"transparent"
                        border.color:pcb_color

                        Text{
                            text:"SV1"
                            anchors.centerIn: parent
                            font.pointSize:text_size
                            font.family:font_family
                            color:pcba_txt_color
                        }
                    }
                    Rectangle{
                        id:sv2
                        width:100
                        height:50
                        radius:40
                        color:"transparent"
                        border.color:pcb_color

                        Text{
                            text:"SV2"
                            anchors.centerIn: parent
                            font.pointSize:text_size
                            font.family:font_family
                            color:pcba_txt_color
                        }
                    }
                    Rectangle{
                        id:sv3
                        width:100
                        height:50
                        radius:40
                        color:"transparent"
                        border.color:pcb_color

                        Text{
                            text:"SV3"
                            anchors.centerIn: parent
                            font.pointSize:text_size
                            font.family:font_family
                            color:pcba_txt_color
                        }
                    }

                }

            }
            Loader{
                id:pvRectLoader

                sourceComponent: rect

                anchors.left:parent.left
                anchors.leftMargin: 340
                anchors.top:parent.top
                anchors.topMargin: 40

            }
            Rectangle{
                id:pv_line1
                width:60
                height:3
                color: pv_lineColor
                anchors.left:parent.left
                anchors.leftMargin: 380
                anchors.top:parent.top
                anchors.topMargin: 75
            }
            Rectangle{
                id:pv_line2
                width:3
                height:180
                color: pv_lineColor
                anchors.left:parent.left
                anchors.leftMargin: 440
                anchors.top:parent.top
                anchors.topMargin: 75
            }
            Loader{
                id:svRectLoader

                sourceComponent: rect

                anchors.left:parent.left
                anchors.leftMargin: 340
                anchors.top:parent.top
                anchors.topMargin: 140

            }
            Rectangle{
                id:sv_line1
                width:30
                height:3
                color: sv_lineColor
                anchors.left:parent.left
                anchors.leftMargin: 380
                anchors.top:parent.top
                anchors.topMargin: 170
            }
            Rectangle{
                id:sv_line2
                width:3
                height:80
                color: sv_lineColor
                anchors.left:parent.left
                anchors.leftMargin: 410
                anchors.top:parent.top
                anchors.topMargin: 170
            }

            //*******************************Regulator Block****************************8\
            Column{
                spacing:30
                anchors.left:parent.left
                anchors.leftMargin: 130
                anchors.top:parent.top
                anchors.topMargin:240
                Rectangle{
                    id:regulator12v
                    width:130
                    height:60
                    radius: 40
                    color: "transparent"
                    border.color:pcb_color
                    Text{
                        text:"Regulator\n(12V-36V)"
                        anchors.centerIn: parent
                        font.pointSize:text_size
                        font.family:font_family
                        color:pcba_txt_color
                    }
                }
                Rectangle{
                    id:regulator24v
                    width:130
                    height:60
                    radius: 40
                    color: "transparent"
                    border.color:pcb_color
                    Text{
                        text:"Regulator\n(24V)"
                        anchors.centerIn: parent
                        font.pointSize:text_size
                        font.family:font_family
                        color:pcba_txt_color
                    }
                }
                Rectangle{
                    id:regulator36v
                    width:130
                    height:60
                    radius: 40
                    color: "transparent"
                    border.color:pcb_color
                    Text{
                        text:"Regulator\n(36V-24V)"
                        anchors.centerIn: parent
                        font.pointSize:text_size
                        font.family:font_family
                        color:pcba_txt_color
                    }
                }
                Row{
                    spacing: 30
                    Rectangle{
                        id:r230VAC
                        width:130
                        height:60
                        radius: 40
                        color: "transparent"
                        border.color:pcb_color
                        Text{
                            text:"230VAC"
                            anchors.centerIn: parent
                            font.pointSize:text_size
                            font.family:font_family
                            color:pcba_txt_color
                        }
                    }
                    Rectangle{
                        id:smps
                        width:130
                        height:60
                        radius: 40
                        color: "transparent"
                        border.color:pcb_color
                        Text{
                            text:"SMPS"
                            anchors.centerIn: parent
                            font.pointSize:text_size
                            font.family:font_family
                            color:pcba_txt_color
                        }
                    }
                }
            }
            Rectangle{
                id:reg1_line1
                width:110
                height:3
                color:line_color
                anchors.left:parent.left
                anchors.leftMargin: 260
                anchors.top:parent.top
                anchors.topMargin:270
            }
            Rectangle{
                id:reg2_line1
                width:50
                height:3
                color:line_color
                anchors.left:parent.left
                anchors.leftMargin: 260
                anchors.top:parent.top
                anchors.topMargin:350
            }
            Rectangle{
                id:reg2_line2
                width:3
                height:40
                color:line_color
                anchors.left:parent.left
                anchors.leftMargin: 310
                anchors.top:parent.top
                anchors.topMargin:310
            }
            Rectangle{
                id:reg2_line3
                width:60
                height:3
                color:line_color
                anchors.left:parent.left
                anchors.leftMargin: 310
                anchors.top:parent.top
                anchors.topMargin:310
            }

            Rectangle{
                id:reg4_line1
                width:30
                height:3
                color:line_color
                anchors.left:parent.left
                anchors.leftMargin: 260
                anchors.top:parent.top
                anchors.topMargin:535
            }
            Rectangle{
                id:reg4_line2
                width:30
                height:3
                color:line_color
                anchors.left:parent.left
                anchors.leftMargin: 420
                anchors.top:parent.top
                anchors.topMargin:535
            }
            Rectangle{
                id:reg4_line3
                width:3
                height:80
                color:line_color
                anchors.left:parent.left
                anchors.leftMargin: 450
                anchors.top:parent.top
                anchors.topMargin:455
            }
            Rectangle{
                id:reg4_line4
                width:190
                height:3
                color:line_color
                anchors.left:parent.left
                anchors.leftMargin: 260
                anchors.top:parent.top
                anchors.topMargin:455
            }
            Rectangle{
                id:ppr1_line1
                width:3
                height:155
                color:line_color
                anchors.left:parent.left
                anchors.leftMargin: 520
                anchors.top:parent.top
                anchors.topMargin: 100
            }

            Rectangle{
                id:blower
                width:100
                height:50
                radius: 40
                color: "transparent"
                border.color:pcb_color
                anchors.left:parent.left
                anchors.leftMargin: 540
                anchors.top:parent.top
                anchors.topMargin: 130
                Text{
                    text:"Blower"
                    anchors.centerIn: parent
                    font.pointSize:text_size
                    font.family:font_family
                    color:pcba_txt_color
                }
            }
            Rectangle{
                id:blower_line1
                width:3
                height:75
                color:line_color
                anchors.left:parent.left
                anchors.leftMargin: 568
                anchors.top:parent.top
                anchors.topMargin: 180
            }
            Column{
                id:pcb
                spacing:80
                anchors.left: parent.left
                anchors.margins: 750
                anchors.top:parent.top
                anchors.topMargin: 100
                Rectangle{
                    id:pcb1
                    width:comp_width
                    height:comp_height
                    color:"transparent"
                    border.color:pcb_color
                    Text{
                        text:"10bar"
                        anchors.centerIn: parent
                        font.pointSize:text_size
                        font.family:font_family
                        color:pcba_txt_color
                    }
                }
                Rectangle{
                    id:pcb2
                    width:comp_width
                    height:comp_height
                    color:"transparent"
                    border.color:pcb_color
                    Text{
                        text:"160mbar"
                        anchors.centerIn: parent
                        font.pointSize:text_size
                        font.family:font_family
                        color:pcba_txt_color
                    }
                }
                Rectangle{
                    id:pcb3
                    width:comp_width
                    height:comp_height
                    color:"transparent"
                    border.color:pcb_color
                    Text{
                        text:"100mbar"
                        anchors.centerIn: parent
                        font.pointSize:text_size
                        font.family:font_family
                        color:pcba_txt_color
                    }
                }
                //**************Co2 PCB*****************************\\

            }

            //****************************pressureSensorComp********************************\\
            Loader{
                id:p1
                sourceComponent: pressureSensorComp
                anchors.left: parent.left
                anchors.leftMargin: 700
                anchors.top:parent.top
                anchors.topMargin: 20
                Rectangle{
                    color:"transparent"
                    Text{
                        text:"P1"
                        color:txt_clr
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
                id:p2
                sourceComponent: pressureSensorComp
                anchors.left: parent.left
                anchors.leftMargin: 750
                anchors.top:parent.top
                anchors.topMargin: 20
                Rectangle{
                    color:"transparent"
                    Text{
                        text:"P2"
                        color:txt_clr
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
                id:p3
                sourceComponent: pressureSensorComp
                anchors.left: parent.left
                anchors.leftMargin: 800
                anchors.top:parent.top
                anchors.topMargin: 20
                Rectangle{
                    color:"transparent"
                    Text{
                        text:"P3"
                        color:txt_clr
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
                id:p4
                sourceComponent: pressureSensorComp
                anchors.left: parent.left
                anchors.leftMargin: 850
                anchors.top:parent.top
                anchors.topMargin: 20
                Rectangle{
                    color:"transparent"
                    Text{
                        text:"P4"
                        color:txt_clr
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
                id:p5
                sourceComponent: pressureSensorComp
                anchors.left: parent.left
                anchors.leftMargin: 700
                anchors.top:parent.top
                anchors.topMargin: 150
                Rectangle{
                    color:"transparent"
                    Text{
                        text:"P5"
                        color:txt_clr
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
                id:p6
                sourceComponent: pressureSensorComp
                anchors.left: parent.left
                anchors.leftMargin: 750
                anchors.top:parent.top
                anchors.topMargin: 150
                Rectangle{
                    color:"transparent"
                    Text{
                        text:"P6"
                        color:txt_clr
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
                id:p7
                sourceComponent: pressureSensorComp
                anchors.left: parent.left
                anchors.leftMargin: 800
                anchors.top:parent.top
                anchors.topMargin: 150
                Rectangle{
                    color:"transparent"
                    Text{
                        text:"P7"
                        color:txt_clr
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
                id:p9
                sourceComponent: pressureSensorComp
                anchors.left: parent.left
                anchors.leftMargin: 850
                anchors.top:parent.top
                anchors.topMargin: 150
                Rectangle{
                    color:"transparent"
                    Text{
                        text:"p9"
                        color:txt_clr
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
                id:p8
                sourceComponent: pressureSensorComp
                anchors.left: parent.left
                anchors.leftMargin: 700
                anchors.top:parent.top
                anchors.topMargin: 280
                Rectangle{
                    color:"transparent"
                    Text{
                        text:"P8"
                        color:txt_clr
                        anchors.top:parent.top
                        anchors.topMargin: 26
                        anchors.left:parent.left
                        anchors.leftMargin: 16
                        font.pointSize: font_p1Size
                        font.family: font_family
                    }
                }

            }
            Loader{
                id:p10
                sourceComponent: pressureSensorComp
                anchors.left: parent.left
                anchors.leftMargin: 750
                anchors.top:parent.top
                anchors.topMargin: 280
                Rectangle{
                    color:"transparent"
                    Text{
                        text:"P10"
                        color:txt_clr
                        anchors.top:parent.top
                        anchors.topMargin: 26
                        anchors.left:parent.left
                        anchors.leftMargin: 16
                        font.pointSize: font_p1Size
                        font.family: font_family
                    }
                }

            }
            Loader{
                id:p11
                sourceComponent: pressureSensorComp
                anchors.left: parent.left
                anchors.leftMargin: 800
                anchors.top:parent.top
                anchors.topMargin: 280
                Rectangle{
                    color:"transparent"
                    Text{
                        text:"P11"
                        color:txt_clr
                        anchors.top:parent.top
                        anchors.topMargin: 26
                        anchors.left:parent.left
                        anchors.leftMargin: 16
                        font.pointSize: font_p1Size
                        font.family: font_family
                    }
                }

            }
            Loader{
                id:p12
                sourceComponent: pressureSensorComp
                anchors.left: parent.left
                anchors.leftMargin: 850
                anchors.top:parent.top
                anchors.topMargin: 280
                Rectangle{
                    color:"transparent"
                    Text{
                        text:"P12"
                        color:txt_clr
                        anchors.top:parent.top
                        anchors.topMargin: 26
                        anchors.left:parent.left
                        anchors.leftMargin: 16
                        font.pointSize: font_p1Size
                        font.family: font_family
                    }
                }


            }
            //******************************pressureSensorCompLines**************************\\
            Rectangle{
                id:p10_line1
                width:70
                height:3
                color:p10_lineColor
                anchors.left: parent.left
                anchors.leftMargin: 680
                anchors.top:parent.top
                anchors.topMargin: 120
            }
            Rectangle{
                id:p10_line2
                width:3
                height:135
                color:p10_lineColor
                anchors.left: parent.left
                anchors.leftMargin: 680
                anchors.top:parent.top
                anchors.topMargin: 120
            }
            Rectangle{
                id:p10_line3
                width:100
                height:3
                color:p10_lineColor
                anchors.left: parent.left
                anchors.leftMargin: 580
                anchors.top:parent.top
                anchors.topMargin: 255
            }
            Rectangle{
                id:p160_line1
                width:170
                height:3
                color:p160_lineColor
                anchors.left: parent.left
                anchors.leftMargin: 585
                anchors.top:parent.top
                anchors.topMargin: 270
            }
            Rectangle{
                id:p100_line1
                width:70
                height:3
                color:p100_lineColor
                anchors.left: parent.left
                anchors.leftMargin: 680
                anchors.top:parent.top
                anchors.topMargin: 380
            }
            Rectangle{
                id:p100_line2
                width:3
                height:70
                color:p100_lineColor
                anchors.left: parent.left
                anchors.leftMargin: 680
                anchors.top:parent.top
                anchors.topMargin: 310
            }
            Rectangle{
                id:p100_line3
                width:100
                height:3
                color:p100_lineColor
                anchors.left: parent.left
                anchors.leftMargin: 585
                anchors.top:parent.top
                anchors.topMargin: 310
            }
            Loader{
                sourceComponent: rect
                anchors.left: parent.left
                anchors.leftMargin: 880
                anchors.top:parent.top
                anchors.topMargin: 20
            }
                                Rectangle{
                                    id:p1_line1
                                    width:20
                                    height:3
                                    color:p10_lineColor
                                    anchors.left: parent.left
                                    anchors.leftMargin: 920
                                    anchors.top:parent.top
                                    anchors.topMargin: 50
                                }
                                Rectangle{
                                    id:p1_line2
                                    width:3
                                    height:70
                                    color:p10_lineColor
                                    anchors.left: parent.left
                                    anchors.leftMargin: 940
                                    anchors.top:parent.top
                                    anchors.topMargin: 50
                                }
                                Rectangle{
                                    id:p1_line3
                                    width:90
                                    height:3
                                    color:p10_lineColor
                                    anchors.left: parent.left
                                    anchors.leftMargin: 850
                                    anchors.top:parent.top
                                    anchors.topMargin: 120
                                }
                                Loader{
                                    sourceComponent: rect
                                    anchors.left: parent.left
                                    anchors.leftMargin: 880
                                    anchors.top:parent.top
                                    anchors.topMargin: 150
                                }
                                Rectangle{
                                    id:p5_line1
                                    width:20
                                    height:3
                                    color:p160_lineColor
                                    anchors.left: parent.left
                                    anchors.leftMargin: 920
                                    anchors.top:parent.top
                                    anchors.topMargin: 180
                                }
                                Rectangle{
                                    id:p5_line2
                                    width:3
                                    height:90
                                    color:p160_lineColor
                                    anchors.left: parent.left
                                    anchors.leftMargin: 940
                                    anchors.top:parent.top
                                    anchors.topMargin: 180
                                }
                                Rectangle{
                                    id:p5_line3
                                    width:90
                                    height:3
                                    color:p160_lineColor
                                    anchors.left: parent.left
                                    anchors.leftMargin: 850
                                    anchors.top:parent.top
                                    anchors.topMargin: 270
                                }
                                Loader{
                                    sourceComponent: rect
                                    anchors.left: parent.left
                                    anchors.leftMargin: 880
                                    anchors.top:parent.top
                                    anchors.topMargin: 280
                                }
                                Rectangle{
                                    id:p11_line1
                                    width:20
                                    height:3
                                    color:p100_lineColor
                                    anchors.left: parent.left
                                    anchors.leftMargin: 920
                                    anchors.top:parent.top
                                    anchors.topMargin: 310
                                }
                                Rectangle{
                                    id:p11_line2
                                    width:3
                                    height:70
                                    color:p100_lineColor
                                    anchors.left: parent.left
                                    anchors.leftMargin: 940
                                    anchors.top:parent.top
                                    anchors.topMargin: 310
                                }
                                Rectangle{
                                    id:p11_line3
                                    width:90
                                    height:3
                                    color:p100_lineColor
                                    anchors.left: parent.left
                                    anchors.leftMargin: 850
                                    anchors.top:parent.top
                                    anchors.topMargin: 380
                                }
//*****************************Gas Analzyer************************************************\\
                                Rectangle{
                                    id:gas_analyser
                                    width:130
                                    height:60
                                    radius: 40
                                    color:"transparent"
                                    border.color:pcb_color
                                    anchors.left: parent.left
                                    anchors.leftMargin: 540
                                    anchors.top:parent.top
                                    anchors.topMargin: 420
                                    Text{
                                        text:"Gas Analyser"
                                        anchors.centerIn: parent
                                        font.pointSize:text_size
                                        font.family:font_family
                                        color:pcba_txt_color
                                    }
                                }
                                Column{
                                    spacing:20
                                    anchors.left: parent.left
                                    anchors.margins: 750
                                    anchors.top:parent.top
                                    anchors.topMargin: 440
                                Rectangle{
                                    id:c02
                                    width:comp_width
                                    height:comp_height
                                    color:"transparent"
                                    border.color:pcb_color

                                    Text{
                                        text:"CO2"
                                        anchors.centerIn: parent
                                        font.pointSize:text_size
                                        font.family:font_family
                                        color:pcba_txt_color
                                    }
                                }
                                Rectangle{
                                    id:o2
                                    width:comp_width
                                    height:comp_height
                                    color:"transparent"
                                    border.color:pcb_color

                                    Text{
                                        text:"O2"
                                        anchors.centerIn: parent
                                        font.pointSize:text_size
                                        font.family:font_family
                                        color:pcba_txt_color
                                    }
                                }
                                }
                                Rectangle{
                                    id:c02_line1
                                    width:80
                                    height:3
                                    color:line_color
                                    anchors.left: parent.left
                                    anchors.margins: 670
                                    anchors.top:parent.top
                                    anchors.topMargin: 460
                                }
                                Rectangle{
                                    id:c02_line2
                                    width:3
                                    height:20
                                    color:line_color
                                    anchors.left: parent.left
                                    anchors.margins: 800
                                    anchors.top:parent.top
                                    anchors.topMargin: 490
                                }
                                Rectangle{
                                    id:gas_line1
                                    width:3
                                    height:100
                                    color:line_color
                                    anchors.left: parent.left
                                    anchors.leftMargin: 580
                                    anchors.top:parent.top
                                    anchors.topMargin: 320
                                }
                                Rectangle{
                                    id:gas_line3
                                    width:30
                                    height:3
                                    color:line_color
                                    anchors.left: parent.left
                                    anchors.leftMargin: 510
                                    anchors.top:parent.top
                                    anchors.topMargin: 450
                                }
                                Rectangle{
                                    id:gas_line4
                                    width:3
                                    height:70
                                    color:line_color
                                    anchors.left: parent.left
                                    anchors.leftMargin: 510
                                    anchors.top:parent.top
                                    anchors.topMargin: 380
                                }
                                Rectangle{
                                    id:gas_line5
                                    width:160
                                    height:3
                                    color:line_color
                                    anchors.left: parent.left
                                    anchors.leftMargin: 350
                                    anchors.top:parent.top
                                    anchors.topMargin: 380
                                }
                                Rectangle{
                                    id:gas_line6
                                    width:3
                                    height:70
                                    color:line_color
                                    anchors.left: parent.left
                                    anchors.leftMargin: 350
                                    anchors.top:parent.top
                                    anchors.topMargin: 310
                                }
            }

}
}
