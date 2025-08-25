import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Layouts 1.1
import QtQuick.Controls.Styles 1.4
import SystemLogTableModel 1.0

Item
{
    property real system_btn_width: 400
    property real system_btn_height: 50
    property real system_btn_radius: 10
    property color system_btn_color: "#888888"
    property color alarm_btn_color: "#C62828"
    property color selected_btn_color: "#444444"
    property string system_txt_clr: "white"
    property string font_family: "calibri"
    property real font_size: 25

    property real action_btn_width: 200
    property real action_btn_height: 100
    property real action_btn_radius: 10
    property color action_btn_color:"#444444"
    property string action_txt: ""

    property color txt_color: "#ffd700"
    property real txt_size: 20
    property color font_color: "white"
    property real value_rect_width: 70
    property real value_rect_height: 40

    Row
    {
        x:200
        y:100
        spacing: 50

        Rectangle
        {
            id:_realTime
            width:system_btn_width
            height:system_btn_height
            radius:system_btn_radius
            color:system_btn_color

            Text
            {
                text: "RealTime"
                color: system_txt_clr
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
                    _realTime.color=selected_btn_color
                    _hourly.color=system_btn_color
                    _alarms.color=alarm_btn_color
                }
            }
        }

        Rectangle
        {
            id:_hourly
            width:system_btn_width
            height:system_btn_height
            radius:system_btn_radius
            color:system_btn_color

            Text
            {
                text: "Hourly"
                color: system_txt_clr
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
                    tableModelId.get_Hourly_display_data()
                    realTime.color=system_btn_color
                    hourly.color=selected_btn_color
                    alarms.color=alarm_btn_color
                    alarmView.visible=false
                    hourView.visible = true
                }
            }
        }

        Rectangle
        {
            id:_alarms
            width:system_btn_width
            height:system_btn_height
            radius:system_btn_radius
            color:alarm_btn_color

            Text
            {
                text: "Alarms"
                color: system_txt_clr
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
                    tableModelId.get_display_data();
                    console.log(tableViewId.rows);
                    console.log(tableViewId.height);
                    realTime.color=system_btn_color
                    hourly.color=system_btn_color
                    alarms.color=selected_btn_color
                    alarmView.visible=true
                    hourView.visible = false
                }
            }
        }
    }

    Row
    {
        x:200
        y:150
        spacing: 50

        Rectangle
        {
            id:alarmView
            x:20
            y:20
            width: 1300
            height: 750
            color: "grey"
            visible: true

            HorizontalHeaderView
            {
                id: horizontalHeader
                anchors.left: tableViewId.left
                anchors.top: parent.top
                syncView: tableViewId
            }

            VerticalHeaderView
            {
                id: verticalHeader
                anchors.top: tableViewId.top
                anchors.left: parent.left
                syncView: tableViewId
            }

            SystemLogTableModel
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

                clip: true
                model: tableModelId

                ScrollBar.vertical: ScrollBar
                {
                    id: tableVerticalBar;
                    active: tableVerticalBar.active
                    policy:ScrollBar.AlwaysOn
                    hoverEnabled: true
                    size: tableViewId.height
                    anchors.top: parent.top
                    anchors.right: parent.right
                    anchors.bottom: parent.bottom
                }

                delegate:  Label
                {
                    text: model.tabledata
                    padding: 12
                    Rectangle
                    {
                        anchors.fill: parent
                        color: "#efefef"
                        z: -1
                    }
                }
            }
        }

        Rectangle
        {
            id:hourView
            x:20
            y:20
            width:1000
            height:900
            color:"grey"
            visible: false

            HorizontalHeaderView
            {
                id: hourhorizontalHeader
                anchors.left: hourtableViewId.left
                anchors.top: parent.top
                syncView: hourtableViewId
               //clip: true
            }

            VerticalHeaderView
            {
                id: hourverticalHeader
                anchors.top: hourtableViewId.top
                anchors.left: parent.left
                syncView: hourtableViewId
            }

            SystemLogTableModel
            {
                id: hourtableModelId
            }

            TableView
            {
                id: hourtableViewId
                anchors.left: hourverticalHeader.right
                anchors.top: hourhorizontalHeader.bottom
                anchors.right: parent.right
                anchors.bottom: parent.bottom
                visible: true

                columnSpacing: 1
                rowSpacing: 1
                interactive: true

                clip: true
                ScrollBar.vertical: ScrollBar
                {
                    id: hourtableVerticalBar;
                    active: hourtableHorizontalBar.active
                    policy:ScrollBar.AlwaysOn
                    hoverEnabled: true
                    size: hourtableViewId.height
                    anchors.top: parent.top
                    anchors.right: parent.right
                    anchors.bottom: parent.bottom
                }
                ScrollBar.horizontal: ScrollBar
                {
                    id: hourtableHorizontalBar;
                    active: hourtableVerticalBar.active
                }

                model: hourtableModelId

                delegate: Label
                {
                    text: model.tabledata
                    padding: 12
                    Rectangle
                    {
                        anchors.fill: parent
                        color: "#efefef"
                        z: -1
                    }
                }
            }
        }
    }
}
