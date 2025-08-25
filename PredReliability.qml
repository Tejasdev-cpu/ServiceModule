import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Layouts 1.1
import QtQuick.Controls.Styles 1.4
import ServiceModeTableModel 1.0
//import SystemLogTableModel 1.0

Rectangle
{
    width: 1100   // or: anchors.fill: parent (if parent has a defined width)
    height: 900
    color: "lightgrey"
    anchors.left: parent.left
    anchors.leftMargin: 250
    anchors.top: parent.top
    anchors.topMargin: 100

    Row
    {
        Rectangle
        {
            id:_tableRect
            x:10
            y:10
            width: 1100
            height:900
            color: "lightgrey"

            ServiceModeTableModel
            {
                id: _serviceModeTableModel
            }

            HorizontalHeaderView
            {
                id: _horizontalHeader
                anchors.left: tableViewId.left
                anchors.top: parent.top
                width:1100
                height : 25
                syncView: tableViewId
                clip: true

                delegate: Item
                {
                    implicitHeight: delegateLabel.implicitHeight
                    implicitWidth: delegateLabel.implicitWidth

                    Label
                    {
                        id: delegateLabel
                        text: display
                        font.bold: false
                        font.pixelSize: 16
                        color: "blue"
                    }

                    Rectangle
                    {
                        anchors.left: delegateLabel.left
                        anchors.top: delegateLabel.top
                        anchors.bottom: delegateLabel.bottom
                        width: delegateLabel.implicitWidth
                        color: "lightgrey"
                        z: delegateLabel.z - 1
                    }
                }
            }

            VerticalHeaderView
            {
                id: _verticalHeader
                anchors.top: tableViewId.top
                anchors.left: parent.left                
                syncView: tableViewId
                clip:true
            }

            TableView
            {
                id: tableViewId
                visible: true
                anchors.left: _verticalHeader.right
                anchors.top: _horizontalHeader.bottom
                anchors.right: parent.right
                anchors.bottom: parent.bottom
                columnSpacing: 1
                rowSpacing: 1
                interactive: true

                clip: true
                model: _serviceModeTableModel

                ScrollBar.vertical: ScrollBar
                {
                    id: _verticalScrollBar
                    active: _horizontalScrollBar.active
                    policy:ScrollBar.AlwaysOn
                    hoverEnabled: true
                    size: tableViewId.height
                    anchors.top: parent.top
                    anchors.right: parent.right
                    anchors.bottom: parent.bottom
                }
                ScrollBar.horizontal: ScrollBar
                {
                    id: _horizontalScrollBar
                    active: _verticalScrollBar.active
                }

                // Function to set column widths
                columnWidthProvider: function (column)
                {
                    switch(column)
                    {
                        case 0: return 290;
                        case 1: return 290;
                        case 2: return 200;
                        case 3: return 250;
                        case 4: return 220;
                        case 5: return 250;
                        default: return 250;
                    }
                }

                delegate: Label
                {
                    text: model.tabledata
                    font.pixelSize: 18 // Change font size
                    color: "blue" // Change font color
                    padding: 12

                    Rectangle
                    {
                        anchors.fill: parent
                        color: "#efefef"
                        z: -1
                    }
                }

                Component.onCompleted:
                {
                     addColumn("name", "Name")
                     addColumn("age", "Age")
                }
            }
        }
    }
}
