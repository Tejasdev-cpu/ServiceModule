import QtQuick 2.15
import SystemLogTableModel 1.0
import QtQuick.Controls 2.15
import QtQuick.Layouts 1.1
import QtQuick.Controls.Styles 1.4
import Eventlogtablemodel 1.0
import QtQuick.Window 2.15
import DatabaseManager 1.0
import Bomreport 1.0
Rectangle{
id:  reportWindow
width: 1920
height: 1080
color: rect_main_color


property string rect_body_color:"#1A2230"
property string rect_main_color: "#010919"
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
property color  onhover_rect_color:"white"
property color  onhover_text_color:"black"
property string selectedReport: ""
// property color event_report_clr:"cream"

Loader
{
    id: loader
}
SystemLogTableModel
{
    id: tableModelId
}
SystemLogTableModel{
    id: hourtableModelId
}
Eventlogtablemodel{
    id:eventTableModelId
}
Eventlogtablemodel{
    id: hourtableModelId_event
}
Bomreport{
  id:bomtableModelId
}
Bomreport{
  id:hourtableModelId_bom
}

Column{
  spacing:80

  anchors.top: parent.top
  anchors.topMargin: 70
  anchors.left: parent.left
  anchors.leftMargin: 70
Rectangle {
    width: 960
    height: 100
    color: "transparent"


    Row {
        spacing: 20

        Rectangle {
            id: _eventLog
            width: comp_rect_width
            height: comp2_rect_height
            radius: comp_rect_radius
            color: (events_mouseArea.containsMouse || selectedReport === "Events") ? onhover_rect_color : comp_rect_color
            border.color: comp_rect_border_color

            Text {
                text: "Events Report"
                color: (events_mouseArea.containsMouse || selectedReport === "Events") ? onhover_text_color : txt_clr
                font.family: font_family
                font.pixelSize: font_size
                anchors.centerIn: parent
            }

            MouseArea {
                id: events_mouseArea
                anchors.fill: parent
                hoverEnabled: true
                onClicked: {
                    selectedReport = "Events"
                    console.log("clicked events report")
                    // tableModelId.get_display_data()
                    timer_event.start()
                    alarmView_bom.visible = false
                    alarmView_event.visible = true
                    alarmView.visible = false
                }
            }
            Timer {
                id: timer_event
                interval: 20
                repeat: false
                onTriggered: {
                    console.log("Timer event triggered");
                    if (eventTableModelId && eventTableModelId.get_display_data) {
                        console.log("Calling eventTableModelId.get_display_data()");
                        eventTableModelId.get_display_data();
                    } else {
                        console.log("eventTableModelId is not ready or method missing");
                    }
                }
            }
        }

        Rectangle {
            id: _selfLog
            width: comp_rect_width
            height: comp2_rect_height
            radius: comp_rect_radius
            color: (self_mouseArea.containsMouse || selectedReport === "SelfTest") ? onhover_rect_color : comp_rect_color
            border.color: comp_rect_border_color

            Text {
                text: "Self Test Report"
                color: (self_mouseArea.containsMouse || selectedReport === "SelfTest") ? onhover_text_color : txt_clr
                font.family: font_family
                font.pixelSize: font_size
                anchors.centerIn: parent
            }

            MouseArea {
                id: self_mouseArea

                anchors.fill: parent
                hoverEnabled: true
                onClicked: {
                    selectedReport = "SelfTest"
                    console.log("clicked self test report")
                    alarmView.visible = true
                    alarmView_event.visible=false
                    timer_selftest.start()
                    alarmView_bom.visible = false

                }
            }

            Timer {
                id: timer_selftest
                interval: 20
                repeat: false
                onTriggered: {
                    console.log("Timer event triggered");
                    if (tableModelId && tableModelId.get_display_data) {
                        console.log("Calling tableModelId.get_display_data()");
                        tableModelId.get_display_data();
                    } else {
                        console.log("tableModelId is not ready or method missing");
                    }
                }
            }

        }

        Rectangle {
            id: _bomReport
            width: comp_rect_width
            height: comp2_rect_height
            radius: comp_rect_radius
            color: (bom_mouseArea.containsMouse || selectedReport === "BOM") ? onhover_rect_color : comp_rect_color
            border.color: comp_rect_border_color

            Text {
                text: "BOM Report"
                color: (bom_mouseArea.containsMouse || selectedReport === "BOM") ? onhover_text_color : txt_clr
                font.family: font_family
                font.pixelSize: font_size
                anchors.centerIn: parent
            }

            MouseArea {
                id: bom_mouseArea
                anchors.fill: parent
                hoverEnabled: true
                onClicked: {
                       selectedReport = "BOM"
                       console.log("clicked BOM report")
                       alarmView_event.visible=false
                       alarmView_bom.visible = true
                       alarmView.visible=false
                       timer_bom.start()
                   }
            }
            Timer {
                id: timer_bom
                interval: 20
                repeat: false
                onTriggered: {
                    console.log("Timer event triggered");
                    if (bomtableModelId && bomtableModelId.get_display_data) {
                        console.log("Calling BomtableModelId.get_display_data()");
                        bomtableModelId.get_display_data();
                    } else {
                        console.log("BomtableModelId is not ready or method missing");
                    }
                }
            }
        }

        Rectangle {
            id: _reliabilityReport
            width: comp_rect_width
            height: comp2_rect_height
            radius: comp_rect_radius
            color: (reliability_mouseArea.containsMouse || selectedReport === "Reliability") ? onhover_rect_color : comp_rect_color
            border.color: comp_rect_border_color

            Text {
                text: "Reliability Report"
                color: (reliability_mouseArea.containsMouse || selectedReport === "Reliability") ? onhover_text_color : txt_clr
                font.family: font_family
                font.pixelSize: font_size
                anchors.centerIn: parent
            }

            MouseArea {
                id: reliability_mouseArea
                anchors.fill: parent
                hoverEnabled: true
                onClicked: {
                    selectedReport = "Reliability"
                    console.log("clicked reliability report")
                  rec_bom.visible=false

                }
            }
        }
    }
}
    // Connections {
    //     target: obj_data

    //     function onFlowSensorStatus(success) {
    //         hourtableModelId.updateSelfTestColumn("flowSensorStatus", success ? "Pass" : "Fail");
    //     }

    //     function onGasAnalyzerStatus(success) {
    //         hourtableModelId.updateSelfTestColumn("gasAnalyzerStatus", success ? "Pass" : "Fail");
    //     }

    //     function onLeakTestStatus(success) {
    //         hourtableModelId.updateSelfTestColumn("leakTestStatus", success ? "Pass" : "Fail");
    //     }
    // }
Rectangle{
  height:790
  width:1770
  color:"transparent"
  anchors.top: parent.top
  anchors.topMargin: 5
  anchors.left: parent.left
  anchors.leftMargin: 1


        Connections {
                target: selfReportWindow
                onClosing: {
                    console.log("Window is closing, going to main.qml")
                    selectedReport = ""

                    var popupcomponent = Qt.createComponent("qrc:/main.qml")
                    if (popupcomponent.status === Component.Ready) {
                        loader.sourceComponent = popupcomponent
                    } else {
                        console.warn("Failed to load main.qml:", popupcomponent.errorString())
                    }
                }
            }
    Row {

        Rectangle {
            id:alarmView
            visible: selectedReport === "SelfTest"
            onVisibleChanged: {
                if (!visible && selectedReport === "SelfTest")
                    selectedReport = ""
            }
            // visible: false;
            x:10;y:100
            color:rect_color
            width:1770;
            height:800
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
                    var width_col=48;
                    switch (column) {
                    case 0: return 65; // Date/Time
                    case 1: return 80;
                    case 2: return 80;
                    case 3: return width_col;  // TV
                    case 4: return width_col;  // MV
                    case 5: return 55;  // RR
                    case 6: return width_col;  // I:E
                    case 7: return width_col; // Res
                    case 8: return width_col;
                    case 9: return width_col;
                    case 10: return 65;
                    case 11: return 65;
                    case 12: return width_col;
                    case 13: return width_col;
                    case 14: return width_col;
                    case 15: return width_col;
                    case 16: return width_col;
                    case 17: return width_col;
                    case 18: return width_col;
                    case 19: return width_col;
                    case 20: return width_col;
                    case 21: return width_col;
                    case 22: return width_col;
                    case 23:return 70;
                    case 24: return 70;
                    case 25: return width_col;
                    case 26: return 280;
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



          Connections {
                  target: eventReportWindow
                  onClosing: {
                      console.log("Window is closing, going to main.qml")
                      selectedReport = ""

                      // Assuming loader is accessible from here
                      var popupcomponent = Qt.createComponent("qrc:/main.qml")
                      if (popupcomponent.status === Component.Ready) {
                          loader.sourceComponent = popupcomponent
                      } else {
                          console.warn("Failed to load main.qml:", popupcomponent.errorString())
                      }
                  }
              }        Rectangle {
            anchors.fill: parent
            color: "transparent"
            width: 900;height:790

            Row {
              anchors.top: parent.top
              anchors.topMargin: 10


                     Rectangle {
                         id:alarmView_event
                         visible: selectedReport === "Events"
                         onVisibleChanged: {
                             if (!visible && selectedReport === "Events")
                                 selectedReport = ""
                         }
                         // visible: false;
                         x:10;y:100
                         color:rect_color
                         width:900;
                         height:790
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

                             model: hourtableModelId_event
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
                 }// Include the event report content here
            // e.g., use alarmView_event and hourView_event content here
        }


    // Row {
    //     Rectangle {
    //         id:alarmView_bom
    //         visible: false;
    //         x:10;y:100
    //         color:"grey"
    //         width: 1000;height:790
    //         HorizontalHeaderView {
    //             id: horizontalHeader_bom
    //             anchors.left: tableViewId_bom.left
    //             anchors.top: parent.top
    //             syncView: tableViewId_bom
    //         }

    //         VerticalHeaderView {
    //             id: verticalHeader_bom
    //             anchors.top: tableViewId_bom.top
    //             anchors.left: parent.left
    //             syncView: tableViewId_bom
    //         }



    //         TableView
    //         {
    //             id: tableViewId_bom

    //             visible: true

    //             anchors.left: verticalHeader_bom.right
    //             anchors.top: horizontalHeader_bom.bottom
    //             anchors.right: parent.right
    //             anchors.bottom: parent.bottom

    //             columnSpacing: 1
    //             rowSpacing: 1
    //             interactive: true
    //             flickableDirection: Flickable.AutoFlickIfNeeded

    //             clip: true
    //             model: bomtableModelId

    //             ScrollBar.vertical: ScrollBar {
    //                 id: tableVerticalBar_bom;
    //                 active: tableHorizontalBar_bom.active
    //                 policy:ScrollBar.AlwaysOn
    //                 hoverEnabled: true
    //                 size: tableViewId_bom.height
    //                 anchors.top: parent.top
    //                 anchors.right: parent.right
    //                 anchors.bottom: parent.bottom
    //             }
    //             property int selectedRow: -1
    //             ScrollBar.horizontal: ScrollBar {
    //                 id:tableHorizontalBar_bom;
    //                 active:  tableVerticalBar_bom.active

    //                 policy: ScrollBar.AlwaysOn

    //             }
    //             delegate: Item {


    //                 Rectangle {
    //                     anchors.fill: parent
    //                     color: (row === tableViewId_bom.selectedRow)
    //                            ? "#E0E0E0"  // Selected row color
    //                            : "white"
    //                     z: -1


    //                 }

    //                 Label {
    //                     anchors.centerIn: parent
    //                     text: model.tabledata
    //                     color:"black"
    //                 }

    //                 MouseArea {
    //                     anchors.fill: parent
    //                     hoverEnabled: true
    //                     onClicked: {
    //                         tableViewId_bom.selectedRow = row;
    //                     }
    //                 }
    //             }



    //         }
    //     }

    //     Rectangle {
    //         id:hourView_bom
    //         visible: selectedReport === "BOM"
    //         onVisibleChanged: {
    //             if (!visible && selectedReport === "BOM")
    //                 selectedReport = ""
    //         }
    //         // visible: false;
    //         x:10;y:100
    //         color:rect_color
    //         width:1000;
    //         height:800
    //         HorizontalHeaderView {
    //             id: hourhorizontalHeader_bom
    //             anchors.left: hourtableViewId_bom.left
    //             anchors.top: parent.top
    //             syncView: hourtableViewId_bom
    //             clip: true
    //         }

    //         VerticalHeaderView {
    //             id: hourverticalHeader_bom
    //             anchors.top: hourtableViewId_bom.top
    //             anchors.left: parent.left
    //             syncView: hourtableViewId_bom

    //         }



    //         TableView {
    //             id: hourtableViewId_bom


    //             visible: true
    //             anchors.left: hourverticalHeader_bom.right
    //             anchors.top: hourhorizontalHeader_bom.bottom
    //             anchors.right: parent.right
    //             anchors.bottom: parent.bottom

    //             columnSpacing: 1
    //             rowSpacing: 1
    //             interactive: true

    //             clip: true
    //             flickableDirection: Flickable.AutoFlickIfNeeded

    //             columnWidthProvider: function(column) {
    //                     switch (column) {
    //                     case 0: return 60;  // Id
    //                     case 1: return 100; // Part No
    //                     case 2: return 150; // Part Description
    //                     case 3: return 100; // Active/Obsolete
    //                     case 4: return 130; // Manufacturer
    //                     case 5: return 130; // Mfg Part No
    //                     case 6: return 90;  // Unit Cost
    //                     case 7: return 90;  // Quantity
    //                     case 8: return 100; // Total
    //                     default: return 100;
    //                     }
    //                 }
    //             ScrollBar.vertical: ScrollBar {
    //                 id: hourtableVerticalBar_bom;
    //                 active: hourtableHorizontalBar_bom.active
    //                 policy:ScrollBar.AlwaysOn
    //                 hoverEnabled: true
    //                 size: hourtableViewId_bom.height
    //                 anchors.top: parent.top
    //                 anchors.right: parent.right
    //                 anchors.bottom: parent.bottom
    //             }

    //             ScrollBar.horizontal: ScrollBar {
    //                 id: hourtableHorizontalBar_bom;
    //                 active:  hourtableVerticalBar_bom.active

    //                 policy: ScrollBar.AlwaysOn

    //             }

    //             model: hourtableModelId_bom
    //             property int selectedRow: -1


    //             delegate: Item {

    //                 Rectangle {
    //                     anchors.fill: parent
    //                     color: (row === hourtableViewId_bom.selectedRow)
    //                            ? "#E0E0E0"  // Selected row color
    //                            : "white"
    //                     z: -1


    //                 }

    //                 Label {
    //                     anchors.centerIn: parent
    //                     text: model.tabledata
    //                     color:"black"
    //                 }

    //                 MouseArea {
    //                     anchors.fill: parent
    //                     hoverEnabled: true
    //                     onClicked: {
    //                         hourtableViewId_bom.selectedRow = row;
    //                     }
    //                 }
    //             }



    //         }
    //     }
    // }

    Row {
      Rectangle {
          id: alarmView_bom
          visible: selectedReport === "BOM"
          x:10; y:100
          color: "grey"
          width: 1060; height: 790

          HorizontalHeaderView {
              id: horizontalHeader_bom
              anchors.left: tableViewId_bom.left
              anchors.top: parent.top
              syncView: tableViewId_bom
          }

          VerticalHeaderView {
              id: verticalHeader_bom
              anchors.top: tableViewId_bom.top
              anchors.left: parent.left
              syncView: tableViewId_bom
          }

          TableView {
              id: tableViewId_bom
              anchors.left: verticalHeader_bom.right
              anchors.top: horizontalHeader_bom.bottom
              anchors.right: parent.right
              anchors.bottom: parent.bottom

              columnSpacing: 1
              rowSpacing: 1
              interactive: true
              clip: true
              model: bomtableModelId

              columnWidthProvider: function(column) {
                  switch (column) {
                  case 0: return 60;  // Id
                  case 1: return 100; // Part No
                  case 2: return 250; // Part Description
                  case 3: return 100; // Active/Obsolete
                  case 4: return 130; // Manufacturer
                  case 5: return 130; // Mfg Part No
                  case 6: return 80;  // Unit Cost
                  case 7: return 80;  // Quantity
                  case 8: return 80; // Total
                  default: return 100;
                  }
              }

              ScrollBar.vertical: ScrollBar {
                  policy: ScrollBar.AlwaysOn
                  hoverEnabled: true
                  anchors.top: parent.top
                  anchors.right: parent.right
                  anchors.bottom: parent.bottom
              }

              ScrollBar.horizontal: ScrollBar {
                  policy: ScrollBar.AlwaysOn
              }

              property int selectedRow: -1

              delegate: Item {
                implicitHeight:40
                implicitWidth: 900
                  Rectangle {
                      anchors.fill: parent
                      color: (row === tableViewId_bom.selectedRow) ? "#E0E0E0" : "white"
                      z: -1
                  }

                  Label {
                      anchors.centerIn: parent
                      text: model.tabledata
                      color: "black"
                  }

                  MouseArea {
                      anchors.fill: parent
                      hoverEnabled: true
                      onClicked: {
                          tableViewId_bom.selectedRow = row;
                      }
                  }
              }
          }
      }

    }



  }

}
}




