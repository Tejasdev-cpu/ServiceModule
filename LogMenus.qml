import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Layouts 1.1
import QtQuick.Controls.Styles 1.4
import LogEvent 1.0
import LogSelf 1.0
Rectangle {
    width: 1920
    height: 1080
    color: "transparent"



    property real   comp_rect_width: 225
    property real   comp_rect_height: 40
    property real   comp_rect_radius: 12
    property real   comp2_rect_height: 50
    property string comp_rect_color: "transparent"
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
    property string selectedReport: ""
    property color  onhover_rect_color:"white"
    property color  onhover_text_color:"black"
    property bool showEventLogView: false
    property bool showSelfTestView: false

    Column{
      spacing:80

      anchors.top: parent.top
      anchors.topMargin: 70
      anchors.right: parent.right
      anchors.rightMargin:1850

    Rectangle {
        width: 960
        height: 100
        color: "transparent"

    Row
    {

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
                text: "System"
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
            // color: comp_rect_color
            border.color:comp_rect_border_color
            color: (events_mouseArea.containsMouse || selectedReport === "Events") ? onhover_rect_color : comp_rect_color

            Text
            {
                text: "Events"
                // color: txt_clr
                color: (events_mouseArea.containsMouse || selectedReport === "Events") ? onhover_text_color : txt_clr

                font.family: font_family
                font.pixelSize: font_size
                anchors.centerIn: parent
            }

            MouseArea
            {
                id: events_mouseArea

                anchors.fill: parent
                onClicked:
                {



                    selectedReport = "Events"
                        showEventLogView = true
                        showSelfTestView = false
                        console.log("event log clicked");
                        timer_event.start();

                }
            }
            Timer {
                id:timer_event
                interval: 20
                repeat: false
                onTriggered: {
                    eventTableModelId.get_display_data();


                }
            }

        }

        Rectangle
        {
            id:_bomReport
            width: comp_rect_width
            height: comp2_rect_height
            radius: comp_rect_radius
            color: (self_mouseArea.containsMouse || selectedReport === "SelfTest") ? onhover_rect_color : comp_rect_color
            border.color: comp_rect_border_color

            Text
            {
                text: "Self Test"
                color: (self_mouseArea.containsMouse || selectedReport === "SelfTest") ? onhover_text_color : txt_clr
                font.family:font_family
                font.pixelSize: font_size
                anchors.centerIn: parent
            }

            MouseArea
            {
                id:self_mouseArea
                anchors.fill: parent
                onClicked:
                {
                    selectedReport = "SelfTest"
                       showEventLogView = false
                       showSelfTestView = true
                       console.log("clicked self test log")
                       timer_selftest.start();             }
            }
            Timer {
                id:timer_selftest
                interval: 20
                repeat: false
                onTriggered: {
                    tableModelId.get_display_data();

                }
            }

        }
    }
    }
    Rectangle{
      height:790
      width:1770
      color:"transparent"
      anchors.top: parent.top
      anchors.topMargin: 5
      anchors.left: parent.left
      anchors.leftMargin: 1
    Row {
        Rectangle {
            id:alarmView_event
            visible: false;
            x:10;y:100
            color:"grey"
            width: 650;height:810
            HorizontalHeaderView {
                id: horizontalHeader_event
                anchors.left: tableViewId_event.left
                anchors.top: parent.top
                syncView: tableViewId_event
            }

            VerticalHeaderView {
                id: verticalHeader_event
                anchors.top: tableViewId_event.top
                anchors.left: parent.left
                syncView: tableViewId_event
            }


LogEvent{
    id:eventTableModelId
}
            TableView
            {
                id: tableViewId_event

                visible: true

                anchors.left: verticalHeader_event.right
                anchors.top: horizontalHeader_event.bottom
                anchors.right: parent.right
                anchors.bottom: parent.bottom

                columnSpacing: 1
                rowSpacing: 1
                interactive: true

                clip: true
                model: eventTableModelId
                    ScrollBar.vertical: ScrollBar {
                        id: tableVerticalBar_event;
                        active: tableVerticalBar_event.active
                        policy:ScrollBar.AlwaysOn
                        hoverEnabled: true
                        size: tableViewId_event.height
                        anchors.top: parent.top
                        anchors.right: parent.right
                        anchors.bottom: parent.bottom
                    }
 property int selectedRow: -1
                    delegate: Item {
implicitHeight: 40
implicitWidth: 920

                        Rectangle {
                            anchors.fill: parent
                            // color: (row === hourtableViewId_event.selectedRow)
                            //        ? "#90caf9"      // Selected row color
                            //        : (hovered ? "#e3f2fd" : "white")
                            z: -1
                            color: "#efefef"


                        }

                        Label {
                            anchors.centerIn: parent
                            text: model.tabledata
                        }

                        MouseArea {
                            anchors.fill: parent
                            hoverEnabled: true
                            onClicked: {
                                eventTableModelId.selectedRow = row;
                            }
                        }
                    }
                  }
        }

        Rectangle {
            id:hourView_event
            // visible: selectedReport === "Events"
                   // onVisibleChanged: {
                   //     if (!visible && selectedReport === "Events")
                   //         selectedReport = ""
                   // }
            visible: showEventLogView

            // visible: false;
            x:10;y:100
            color:rect_color
            width:650;
            height:810
            HorizontalHeaderView {
                id: hourhorizontalHeader_event
                anchors.left: hourtableViewId_event.left
                anchors.top: parent.top
                syncView: hourtableViewId_event
               //clip: true
            }

            VerticalHeaderView {
                id: hourverticalHeader_event
                anchors.top: hourtableViewId_event.top
                anchors.left: parent.left
                syncView: hourtableViewId_event

            }
            LogEvent{
                id: hourtableModelId_event
            }


            TableView {
                id: hourtableViewId_event
                visible: true
                anchors.left: hourverticalHeader_event.right
                anchors.top: hourhorizontalHeader_event.bottom
                anchors.right: parent.right
                anchors.bottom: parent.bottom

                columnSpacing: 1
                rowSpacing: 1
                interactive: true

                clip: true
                columnWidthProvider: function(column) {
                    var width_col=45;
                    switch (column) {
                    case 0: return 30; // Date/Time
                      // I:E

                    case 1: return 70; // AlarmName
                    case 2: return 70;  // PIP
                    case 3: return 60;  // PEEP
                    case 4: return width_col;  // FiO2
                    case 5: return width_col;  // TV
                    case 6: return width_col;  // MV
                    case 7: return width_col;  // RR
                    case 8: return width_col;  // I:E
                    case 9: return width_col; // Res
                        case 10: return width_col;
                        case 11: return width_col;
                        case 12: return 250;

                    // case 10:return width_col;

                    default: return 100;
                    }
                }

                ScrollBar.vertical: ScrollBar {
                    id: hourtableVerticalBar_event;
                    active: hourtableHorizontalBar_event.active
                    policy:ScrollBar.AlwaysOn
                    hoverEnabled: true
                    size: hourtableViewId_event.height
                    anchors.top: parent.top
                    anchors.right: parent.right
                    anchors.bottom: parent.bottom
                }
                ScrollBar.horizontal: ScrollBar {
                    id: hourtableHorizontalBar_event;
                    active:  hourtableVerticalBar_event.active
                }

                model: eventTableModelId
                 property int selectedRow: -1

                    delegate: Item {
                        implicitHeight: 40
                        implicitWidth: 900
                        Rectangle {
                            anchors.fill: parent
                            color: (row === hourtableViewId_event.selectedRow)
                                              ? "#E0E0E0"  // Selected row color
                                              : "white"
                            z: -1


                        }

                        Label {
                            anchors.centerIn: parent
                            text: model.tabledata
                            color:"black"
                        }

                        MouseArea {
                            anchors.fill: parent
                            hoverEnabled: true
                            onClicked: {
                                hourtableViewId_event.selectedRow = row;
                            }
                        }
                    }


            }
        }
    }
    Row {
        Rectangle {
            id:alarmView
            visible: false;
            x:10;y:100
            color:"grey"
            width: 1230;height:810
            HorizontalHeaderView {
                id: horizontalHeader
                anchors.left: tableViewId.left
                anchors.top: parent.top
                syncView: tableViewId
            }

            VerticalHeaderView {
                id: verticalHeader
                anchors.top: tableViewId.top
                anchors.left: parent.left
                syncView: tableViewId
            }

            LogSelf
            {
                id: tableModelId
            }

            TableView
            {
                id: tableViewId

                visible: true

                anchors.left: verticalHeader.right
                anchors.top: horizontalHeader.bottom
                anchors.right: parent.right
                anchors.bottom: parent.bottom

                columnSpacing: 1
                rowSpacing: 1
                interactive: true
                flickableDirection: Flickable.AutoFlickIfNeeded

                clip: true
                model: tableModelId
                    ScrollBar.vertical: ScrollBar {
                        id: tableVerticalBar;
                        active: tableHorizontalBar.active
                        policy:ScrollBar.AlwaysOn
                        hoverEnabled: true
                        size: tableViewId.height
                        anchors.top: parent.top
                        anchors.right: parent.right
                        anchors.bottom: parent.bottom
                    }
                    property int selectedRow: -1
                    ScrollBar.horizontal: ScrollBar {
                       id:tableHorizontalBar;
                       active:  tableVerticalBar.active

                       policy: ScrollBar.AlwaysOn

                   }
                       delegate: Item {

                           implicitHeight: 40
                           implicitWidth: 900
                           Rectangle {
                               anchors.fill: parent
                               color: (row === tableViewId.selectedRow)
                                                 ? "#E0E0E0"  // Selected row color
                                                 : "white"
                               z: -1


                           }

                           Label {
                               anchors.centerIn: parent
                               text: model.tabledata
                               color:"black"
                           }

                           MouseArea {
                               anchors.fill: parent
                               hoverEnabled: true
                               onClicked: {
                                   tableViewId.selectedRow = row;
                               }
                           }
                       }



                   }
        }

        Rectangle {
            id:hourView

            // visible: selectedReport === "SelfTest"
            //        onVisibleChanged: {
            //            if (!visible && selectedReport === "SelfTest")
            //                selectedReport = ""
            //        }
            visible: showSelfTestView;
            x:10;y:100
            color:rect_color
            width:1230;
            height:810
            HorizontalHeaderView {
                id: hourhorizontalHeader
                anchors.left: hourtableViewId.left
                anchors.top: parent.top
                syncView: hourtableViewId
                clip: true
            }

            VerticalHeaderView {
                id: hourverticalHeader
                anchors.top: hourtableViewId.top
                anchors.left: parent.left
                syncView: hourtableViewId

            }
            LogSelf{
                id: hourtableModelId
            }


            TableView {
                id: hourtableViewId


               visible: true
                anchors.left: hourverticalHeader.right
                anchors.top: hourhorizontalHeader.bottom
                anchors.right: parent.right
                anchors.bottom: parent.bottom

                columnSpacing: 1
                rowSpacing: 1
                interactive: true

                clip: true
                flickableDirection: Flickable.AutoFlickIfNeeded

                columnWidthProvider: function(column) {
                    var width_col=45;
                    switch (column) {
                    case 0: return 30; // Date/Time
                    case 1: return 70;

                    case 2: return 70;
                    case 3: return width_col;

                    case 4: return width_col;

                    case 5: return width_col;
                    case 6: return width_col;
                    case 7: return 65;
                    case 8: return 65;
                    case 9: return width_col;
                    case 10: return width_col;
                    case 11: return width_col;
                    case 12: return width_col;
                    case 13: return width_col;
                    case 14: return width_col;
                    case 15: return width_col;
                    case 16: return width_col;
                    case 17: return width_col;
                    case 18: return width_col;
                    case 19: return width_col;
                    case 20: return 70;
                    case 21: return 70;
                    case 22: return width_col;

                    default: return 100;
                    }
                }

                ScrollBar.vertical: ScrollBar {
                    id: hourtableVerticalBar;
                    active: hourtableHorizontalBar.active
                    policy:ScrollBar.AlwaysOn
                    hoverEnabled: true
                    size: hourtableViewId.height
                    anchors.top: parent.top
                    anchors.right: parent.right
                    anchors.bottom: parent.bottom
                }

                 ScrollBar.horizontal: ScrollBar {
                    id: hourtableHorizontalBar;
                    active:  hourtableVerticalBar.active

                    policy: ScrollBar.AlwaysOn

                }

                model: hourtableModelId
                property int selectedRow: -1


                   delegate: Item {
                       implicitHeight: 40
                       implicitWidth: 900
                       Rectangle {
                           anchors.fill: parent
                           color: (row === hourtableViewId.selectedRow)
                                             ? "#E0E0E0"  // Selected row color
                                             : "white"
                           z: -1


                       }

                       Label {
                           anchors.centerIn: parent
                           text: model.tabledata
                           color:"black"
                       }

                       MouseArea {
                           anchors.fill: parent
                           hoverEnabled: true
                           onClicked: {
                               hourtableViewId.selectedRow = row;
                           }
                       }
                   }



            }
        }
    }
}
    }
}
