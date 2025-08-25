import QtQuick 2.15
import QtQuick.Window 2.15
import QtQuick.Controls 2.15
import DatabaseManager 1.0


Popup
{
    id:product_Popup
    height:890
    width:1580
    leftMargin: 320
    topMargin: 100
    padding:0
    closePolicy: Popup.CloseOnEscape | Popup.CloseOnPressOutside


    property color clr_cell:"#2A354B"   //"white"
    property color txt_cell_clr:"#B2B9C6"       //"black"
    property color color_tbl:"white"
    property color border_color_tbl:"#ccc"
    property color color_header:"#010919"       //"#ddd"
    property color border_color_header:"transparent"        //"#363737"
    property int selectedIdRowIndex: -1
    property int nRowIndex: -1
    property string rect_body_color:"#1A2230"
    property real width_cell:120        //130
    property real width_cell_s:90       //100

    property string rect_main_color: "#010919"

    property bool isProductSaved: false


    Rectangle{
        id:rec_bom
        width:parent.width
        height: parent.height
        anchors.fill: parent
        signal saveDone()
        color:"#1A2230" //"#ECECEC"

        Component.onCompleted: {
            var rows = DataBase.loadAllRows();
            for (var i = 0; i < rows.length; ++i) {
                myModel.append(rows[i]);
            }
            if (myModel.count === 0) {
                myModel.append({ Id: 1, prod_name:"", Part_no:"", Part_description:"", Active_or_obsolete:"", Manufacturer:"",mfg_date:"",expiry_date:"",warranty:"", Unit_cost:"", Quantity:"", Total:"" });
            }

        }
        ListModel {
            id: myModel
        }

        Column {
            anchors.left: parent.left
            anchors.leftMargin: 30
            anchors.top: parent.top
            anchors.topMargin: 30
            spacing: 0

            Column{
                spacing:2
                Row {
                    spacing: 2

                    Repeater {
                        model: [
                            { label: "Id", width: 40 },
                            { label: "Product Name", width: 180 },  //210
                             { label: "Part No", width: width_cell_s },
                             { label: "Part Description", width: 280 },     //315
                             { label: "Active/Obsolete", width: 145 },
                             { label: "Manufacturer", width: width_cell },
                             // { label: "Mfg Part No", width: width_cell },

                            { label: "Mfg Date", width: width_cell },
                            { label: "Expiry Date", width: width_cell },
                            { label: "Warranty", width: width_cell },


                             { label: "Unit Cost", width:width_cell_s  },
                             { label: "Quantity", width: width_cell_s },
                             { label: "Total", width: width_cell_s }]

                        Rectangle {
                            width: modelData.width
                            height: 40
                            color: color_header
                            border.color: border_color_header

                            Text {
                                anchors.centerIn: parent
                                text: modelData.label
                                font.bold: true
                                font.pointSize: 10
                                color:"#B2B9C6"     //"#363737"
                            }
                        }
                    }
                }


            TableView {
                id: _tableViewId
                width: 1580         //1700
                height: 800         //685


                model: myModel
                clip: true
                columnSpacing: 1
                rowSpacing: 1

                delegate: Row {
                  id :rowDelegate

                    width: _tableViewId.width
                    height: 38
                    spacing: 0.2
                    property bool otherCellFocused: false

                    Rectangle {
                        width: 1680
                        height: 42
                        color: "transparent"
                        border.width: 2
                        border.color: (selectedIdRowIndex === index && !rowDelegate.otherCellFocused) ? rect_main_color: "transparent"
                         z:1
                        Row {
                            spacing: 2
                            anchors.top: parent.top
                            anchors.topMargin: 2
                            anchors.left: parent.left
                            anchors.leftMargin: 2
                            anchors.fill: parent

                            Rectangle {
                                width: 40
                                height: 38
                                color: color_tbl
                                border.color: "transparent"
                                TextField {
                                    anchors.fill: parent
                                    text: model.Id
                                    readOnly: true
                                    color:txt_cell_clr

                                    onActiveFocusChanged: {
                                                            if (activeFocus) {
                                                                selectedIdRowIndex = index;
                                                                rowDelegate.otherCellFocused = false;
                                                            }
                                                        }
                                           background: Rectangle {
                                           color: clr_cell
                                           border.width: 1
                                           border.color: parent.activeFocus ? "transparent" : "transparent"


                                       }
                                }
                            }
                            Rectangle {
                              id:prod_name
                                width:180       //210
                                height: 38
                                color: color_tbl
                                border.color: "transparent"
                                TextField {
                                    anchors.fill: parent
                                    text: model.prod_name
                                    onEditingFinished: model.prod_name = text
                                    color:txt_cell_clr

                                    background: Rectangle {
                                           color: clr_cell
                                           border.width: 2
                                           border.color: parent.activeFocus ? rect_main_color: "transparent"
                                       }
                                    onActiveFocusChanged: {
                                                            if (activeFocus) {
                                                                rowDelegate.otherCellFocused = true;
                                                                selectedIdRowIndex = -1;
                                                            } else {
                                                                rowDelegate.otherCellFocused = false;
                                                            }
                                                        }
                                }
                            }

                            Rectangle {
                              id:part_name
                                width:width_cell_s
                                height: 38
                                color: color_tbl
                                border.color: "transparent"
                                TextField {
                                    anchors.fill: parent
                                    text: model.Part_no
                                    onEditingFinished: model.Part_no = text
                                    color:txt_cell_clr

                                    background: Rectangle {
                                           color: clr_cell
                                           border.width: 2
                                           border.color: parent.activeFocus ? rect_main_color: "transparent"
                                       }
                                    onActiveFocusChanged: {
                                                            if (activeFocus) {
                                                                rowDelegate.otherCellFocused = true;
                                                                selectedIdRowIndex = -1;
                                                            } else {
                                                                rowDelegate.otherCellFocused = false;
                                                            }
                                                        }
                                }
                            }
                            Rectangle {
                              id:prod_desc
                                width:280       //315
                                height: 38
                                color: color_tbl
                                border.color: "transparent"
                                TextField {
                                    anchors.fill: parent
                                    text: model.Part_description
                                    onEditingFinished: model.Part_description = text
                                    color:txt_cell_clr

                                    background: Rectangle {
                                           color: clr_cell
                                           border.width: 2
                                           border.color: parent.activeFocus ? rect_main_color : "transparent"

                                       }
                                    onActiveFocusChanged: {
                                                            if (activeFocus) {
                                                                rowDelegate.otherCellFocused = true;
                                                                selectedIdRowIndex = -1;
                                                            } else {
                                                                rowDelegate.otherCellFocused = false;
                                                            }
                                                        }
                                }
                            }
                            Rectangle {
                              id:active_obsolete
                                width: 145
                                height: 38
                                color: color_tbl
                                border.color: "transparent"
                                TextField {
                                    anchors.fill: parent
                                    text: model.Active_or_obsolete
                                    onEditingFinished: model.Active_or_obsolete = text
                                    color:txt_cell_clr

                                    background: Rectangle {
                                           color: clr_cell
                                           border.width: 2
                                           border.color: parent.activeFocus ? rect_main_color : "transparent"

                                       }
                                    onActiveFocusChanged: {
                                                            if (activeFocus) {
                                                                rowDelegate.otherCellFocused = true;
                                                                selectedIdRowIndex = -1;
                                                            } else {
                                                                rowDelegate.otherCellFocused = false;
                                                            }
                                                        }
                                }
                            }
                            Rectangle {
                              id:mfg
                                width: width_cell
                                height: 38
                                color: color_tbl
                                border.color: "transparent"
                                TextField {
                                    anchors.fill: parent
                                    text: model.Manufacturer
                                    onEditingFinished: model.Manufacturer = text
                                    color:txt_cell_clr

                                    background: Rectangle {
                                           color: clr_cell
                                           border.width: 2
                                           border.color: parent.activeFocus ? rect_main_color : "transparent"

                                       }
                                    onActiveFocusChanged: {
                                                            if (activeFocus) {
                                                                rowDelegate.otherCellFocused = true;
                                                                selectedIdRowIndex = -1;
                                                            } else {
                                                                rowDelegate.otherCellFocused = false;
                                                            }
                                                        }
                                }
                            }
                            // Rectangle {
                            //   id:mfg_part
                            //     width: width_cell
                            //     height: 38
                            //     color: color_tbl
                            //     border.color: "transparent"
                            //     TextField {
                            //         anchors.fill: parent
                            //         text: model.Manufacturing_part_number
                            //         onEditingFinished: model.Manufacturing_part_number = text
                            //         color:txt_cell_clr

                            //         background: Rectangle {
                            //                color: clr_cell
                            //                border.width: 2
                            //                border.color: parent.activeFocus ? rect_main_color : "transparent"

                            //            }
                            //         onActiveFocusChanged: {
                            //                                 if (activeFocus) {
                            //                                     rowDelegate.otherCellFocused = true;
                            //                                     selectedIdRowIndex = -1;
                            //                                 } else {
                            //                                     rowDelegate.otherCellFocused = false;
                            //                                 }
                            //                             }
                            //     }
                            // }
                            Rectangle {
                              id:mfg_date
                                width: width_cell
                                height: 38
                                color: color_tbl
                                border.color: "transparent"
                                TextField {
                                    anchors.fill: parent
                                    text: model.mfg_date
                                    onEditingFinished: model.mfg_date = text
                                    color:txt_cell_clr

                                    background: Rectangle {
                                           color: clr_cell
                                           border.width: 2
                                           border.color: parent.activeFocus ? rect_main_color : "transparent"

                                       }
                                    onActiveFocusChanged: {
                                                            if (activeFocus) {
                                                                rowDelegate.otherCellFocused = true;
                                                                selectedIdRowIndex = -1;
                                                            } else {
                                                                rowDelegate.otherCellFocused = false;
                                                            }
                                                        }
                                }
                            }
                            Rectangle {
                              id:expiry_date
                                width: width_cell
                                height: 38
                                color: color_tbl
                                border.color: "transparent"
                                TextField {
                                    anchors.fill: parent
                                    text: model.expiry_date
                                    onEditingFinished: model.expiry_date = text
                                    color:txt_cell_clr

                                    background: Rectangle {
                                           color: clr_cell
                                           border.width: 2
                                           border.color: parent.activeFocus ? rect_main_color : "transparent"

                                       }
                                    onActiveFocusChanged: {
                                                            if (activeFocus) {
                                                                rowDelegate.otherCellFocused = true;
                                                                selectedIdRowIndex = -1;
                                                            } else {
                                                                rowDelegate.otherCellFocused = false;
                                                            }
                                                        }
                                }
                            }

                            Rectangle {
                              id:warranty
                                width:width_cell
                                height: 38
                                color: color_tbl
                                border.color: "transparent"
                                TextField {
                                    anchors.fill: parent
                                    text: model.warranty
                                    onEditingFinished: model.warranty = text
                                    color:txt_cell_clr

                                    background: Rectangle {
                                           color: clr_cell
                                           border.width: 2
                                           border.color: parent.activeFocus ? rect_main_color: "transparent"
                                       }
                                    onActiveFocusChanged: {
                                                            if (activeFocus) {
                                                                rowDelegate.otherCellFocused = true;
                                                                selectedIdRowIndex = -1;
                                                            } else {
                                                                rowDelegate.otherCellFocused = false;
                                                            }
                                                        }
                                }
                            }

                            // ---- UNIT COST ----
                            Rectangle {
                                id: cost
                                width: width_cell_s
                                height: 38
                                color: color_tbl
                                border.color: "transparent"

                                TextField {
                                    anchors.fill: parent
                                    text: model.Unit_cost !== undefined ? model.Unit_cost.toString() : ""
                                    color: txt_cell_clr

                                    onEditingFinished: {
                                        const cost = Number(text);
                                        const qty = Number(model.Quantity);
                                        if (!isNaN(cost)) {
                                            model.Unit_cost = cost;
                                        }
                                        if (!isNaN(cost) && !isNaN(qty)) {
                                            model.Total = cost * qty;
                                        }
                                    }

                                    onTextChanged: {
                                        const cost = Number(text);
                                        const qty = Number(model.Quantity);
                                        if (!isNaN(cost)) {
                                            model.Unit_cost = cost;
                                        }
                                        if (!isNaN(cost) && !isNaN(qty)) {
                                            model.Total = cost * qty;
                                        }
                                    }

                                    background: Rectangle {
                                        color: clr_cell
                                        border.width: 2
                                        border.color: parent.activeFocus ? rect_main_color : "transparent"
                                    }
                                }
                            }

                            // ---- QUANTITY ----
                            Rectangle {
                                id: quantity
                                width: width_cell_s
                                height: 38
                                color: color_tbl
                                border.color: "transparent"

                                TextField {
                                    anchors.fill: parent
                                    text: model.Quantity !== undefined ? model.Quantity.toString() : ""
                                    color: txt_cell_clr

                                    onEditingFinished: {
                                        const qty = Number(text);
                                        const cost = Number(model.Unit_cost);
                                        if (!isNaN(qty)) {
                                            model.Quantity = qty;
                                        }
                                        if (!isNaN(cost) && !isNaN(qty)) {
                                            model.Total = cost * qty;
                                        }
                                    }

                                    onTextChanged: {
                                        const qty = Number(text);
                                        const cost = Number(model.Unit_cost);
                                        if (!isNaN(qty)) {
                                            model.Quantity = qty;
                                        }
                                        if (!isNaN(qty) && !isNaN(cost)) {
                                            model.Total = qty * cost;
                                        }
                                    }

                                    background: Rectangle {
                                        color: clr_cell
                                        border.width: 2
                                        border.color: parent.activeFocus ? rect_main_color : "transparent"
                                    }
                                }
                            }

                            // ---- TOTAL (Read-Only) ----
                            Rectangle {
                                id: total
                                width: width_cell_s
                                height: 38
                                color: color_tbl
                                border.color: "transparent"

                                TextField {
                                    anchors.fill: parent
                                    readOnly: true
                                    text: model.Total !== undefined ? Number(model.Total).toFixed(2) : "0.00"
                                    color: txt_cell_clr

                                    background: Rectangle {
                                        color: clr_cell
                                        border.width: 2
                                        border.color: "transparent"
                                    }
                                }
                            }
                        }
                    }
                }
            }

        }

    }

        Rectangle{
                height:25
                width:60
                radius:5
                color:"#272F3E"
                border.color:"#4E545F"
                // border.width: 2
                // anchors.fill:parent
                // anchors.top:parent.top
                // anchors.topMargin:6
                anchors.left:parent.left
                anchors.leftMargin:1480

                Text{
                    text:"close"
                    color:"#B2B9C6"
                    font.pixelSize: 17
                    font.styleName: "Rubik"
                    anchors.horizontalCenter: parent.horizontalCenter
                    anchors.verticalCenter: parent.verticalCenter
                }

                MouseArea{
                    anchors.fill: parent
                    onClicked:{
                        product_Popup.close()
                    }
                }
            }

        Column{
            anchors.fill:parent
            anchors.left: parent
            anchors.top:parent
            anchors.leftMargin: 0
            anchors.topMargin:900
         Row{
             spacing: 1300
            Row{
                spacing: 20
                Button {
                    contentItem:Text{
                        text: "Add Row"
                        font.styleName: "Rubik"
                        anchors.centerIn: parent
                        color:"#B2B9C6"
                        font.pointSize: 11.7
                    }

                    background: Rectangle {
                        width:width.parent
                        height:height.parent
                        anchors.fill:parent
                        color: "#1A2230"
                        // border.color: "red"
                        // anchors.centerIn: parent

                    }
                    onClicked: {
                        var nextId = myModel.count > 0 ? myModel.get(myModel.count - 1).Id + 1 : 1;
                        myModel.append({
                            Id: nextId,
                            Part_no: "",
                            Part_description: "",
                            Active_or_obsolete: "",
                            Manufacturer: "",
                             Unit_cost:"",
                            Quantity: "",
                            Total: ""
                        });
                    }
                }

                Button {
                    contentItem:Text{
                        text: "Delete Row"
                        anchors.centerIn: parent
                        font.styleName: "Rubik"
                        color:"#B2B9C6"
                        font.pointSize: 11.7
                    }
                    background: Rectangle {
                        width:width.parent
                        height:height.parent
                        anchors.fill:parent
                        color: "#1A2230"
                        // border.color: "red"
                        // anchors.centerIn: parent

                    }
                    onClicked: {
                        if (selectedIdRowIndex >= 0 && selectedIdRowIndex < myModel.count) {
                            var rowId = myModel.get(selectedIdRowIndex).Id;

                            var deleted = DataBase.deleteRowById(rowId);

                            if (deleted) {
                                myModel.remove(selectedIdRowIndex);
                                selectedIdRowIndex = -1;
                            } else {
                                console.log("Failed to delete from DB");
                            }
                        }
                    }
                }
            }
            Row{
                spacing: 20
                Column{
                    spacing:2
                Button {

                    contentItem:Text{
                        text: "Save"
                        // font.bold: true
                        font.styleName: "Rubik"
                        anchors.centerIn: parent
                        color:"#B2B9C6"
                        font.pointSize: 11.7
                    }
                    background: Rectangle {
                        width:width.parent
                        height:height.parent
                        anchors.fill:parent
                        color: "#1A2230"
                        // border.color: "red"
                        // anchors.centerIn: parent

                    }

                    onClicked: {
                        var allValid = true;
                        for (var i = 0; i < myModel.count; ++i) {
                            var row = myModel.get(i);

                            if (isEmpty(row.Part_no) ||
                                isEmpty(row.Part_description)) {
                                allValid = false;
                                break;
                            }

                        }



                        if (!allValid) {
                            btn_save.visible=true
                            return;
                        } else{
                            btn_save.visible=false

                        }

                        var cleared = DataBase.clearAllRows(); // Step 1: delete all DB rows


                        if (cleared) {
                            for (var i = 0; i < myModel.count; ++i) {
                                var row = myModel.get(i);
                                var success = DataBase.insertRow(row.Id, row.prod_name, row.Part_no, row.Part_description, row.Active_or_obsolete, row.Manufacturer, row.mfg_date, row.expiry_date, row.warranty, row.Unit_cost, row.Quantity, row.Total);
                            }

                            refreshTable();
                            saveDone();

                            // Qt.callLater(() => {
                            //     if (Qt.application.activeWindow && Qt.application.activeWindow.isProductSaved !== undefined) {
                            //         Qt.application.activeWindow.isProductSaved = true;
                            //     }
                            // });
                        } else {
                            console.log("Failed to clear database!");
                        }

                    }
                    function isEmpty(str) {
                        return !str || str.trim() === "";
                    }

                    function refreshTable() {
                        myModel.clear();
                        var rows = DataBase.loadAllRows();
                        for (var i = 0; i < rows.length; ++i) {
                            myModel.append(rows[i]);
                        }
                    }
                }

                Text{

                    id:btn_save
                    anchors.right: parent.right
                    anchors.rightMargin: 240
                    visible: false
                    text: "Please fill in all fields in every row before saving"
                    font.pointSize: 12
                    color: "red"
                }
            }
        }

        }

    }
    }
}

