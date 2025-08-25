import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Layouts 1.1
import QtQuick.Controls.Styles 1.4
import ExcelDbTableModel       1.0

Popup
{
    width:1550
    height: 890
    leftMargin: 320
    topMargin: 100
    padding:0
    closePolicy: Popup.CloseOnEscape | Popup.CloseOnPressOutside

    property int  nCtrlWidth : 350
    property bool bEnable : false
    property string labeltextcolor:"#B2B9C6"
    property color dbcomboboxColor:"#010919"
    property string comboTextColor:"#B2B9C6"
    property string comboTextFontStyle:"Rubik"
    property string dbTextFieldColor:"#010919"

Rectangle
{
    x :250
    y :50
    width: parent.width   // 1600 or: anchors.fill: parent (if parent has a defined width)
    height: parent.height     //950
    color: "#1A2230"             //"lightgrey"
    border.color: "transparent"     //"navy"
    border.width: 2
    anchors.fill : parent

    ExcelDbTableModel
    {
        id: _excelDbTableModel
    }

    Column
    {
        spacing: 15
        padding: 30

        Row
        {
            spacing: 10

            Label
            {
                width:nCtrlWidth
                text: "Select Query Language"
                font.pointSize: 12
                color:labeltextcolor
                font.styleName: "Rubik"
            }

            ComboBox
            {
                id:_comboLang
                width:nCtrlWidth
                font.pointSize: 12
                model: [ "SQL" , "MySQL" , "PostGreSQL" ]

                background: Rectangle{
                    color:dbcomboboxColor
                }

                contentItem: Text{

                    text: _comboLang.currentText
                    color:comboTextColor
                    font.styleName: comboTextFontStyle
                    verticalAlignment: Text.AlignVCenter
                    leftPadding: 10
                }

                onActivated:
                {
                    if( _comboLang.currentIndex === 0 )
                    {
                        _tfServer.text = "DESKTOP-GHTQPH1"
                        _tfPortNo.text = "1433"
                    }
                    else if( _comboLang.currentIndex === 1 ) // MySQL
                    {
                        _tfServer.text = "localhost"
                        _tfPortNo.text = "3306"
                    }
                    else if( _comboLang.currentIndex === 2 ) // PostGreSQL
                    {
                        _tfServer.text   = "127.0.0.1"
                        _tfPortNo.text   = "5432"
                        _tfUserName.text = "postgres";
                    }

                    // Load Database Names for specific Script Language
                    bEnable = (_comboAuth.currentIndex == 1) ? true : false;
                    _comboDbNames.model    = _excelDbTableModel.getAllDatabasesNames( _comboLang.currentText , _tfServer.text , _tfPortNo.text , _tfUserName.text , _tfPassword.text , bEnable )
                    _comboTableNames.model = _excelDbTableModel.getDatabaseTableNames( _comboLang.currentText , _tfServer.text , _tfPortNo.text , _comboDbNames.currentText ,  _tfUserName.text , _tfPassword.text , bEnable )
                    _tfTableName.text      = _comboTableNames.currentText
               }
            }

            Label
            {
                width:nCtrlWidth
                text: "Select Authentication Type"
                font.pointSize: 12
                color:labeltextcolor
                font.styleName: "Rubik"
            }

            ComboBox
            {
                id:_comboAuth
                width:nCtrlWidth
                font.pointSize: 12
                model: [ "Windows Authentication" , "Database Server Authentication" ]

                background: Rectangle{
                    color:dbcomboboxColor
                }

                contentItem: Text{

                    text: _comboAuth.currentText
                    color:comboTextColor
                    font.styleName: comboTextFontStyle
                    verticalAlignment: Text.AlignVCenter
                    leftPadding: 10
                }

                onActivated:
                {
                    bEnable = ( _comboAuth.currentIndex === 0 )? false : true ;
                    _tfUserName.enabled = bEnable
                    _tfPassword.enabled = bEnable
                }
            }
        }

        Row
        {
            spacing: 10

            Label
            {
                width:nCtrlWidth
                text: "Enter Server Name"
                font.pointSize: 12
                color:labeltextcolor
                font.styleName: "Rubik"
            }

            TextField
            {
                id: _tfServer
                width: nCtrlWidth
                font.pointSize: 12
                text: "DESKTOP-GHTQPH1"
                color:comboTextColor
                font.styleName: comboTextFontStyle

                background:Rectangle{
                    color:dbTextFieldColor
                }
            }

            Label
            {
                width:nCtrlWidth
                text: "Enter Port Number"
                font.pointSize: 12
                color:labeltextcolor
                font.styleName: "Rubik"
            }

            TextField
            {
                id: _tfPortNo
                width:nCtrlWidth
                font.pointSize: 12
                text: "1433"
                color:comboTextColor
                font.styleName: comboTextFontStyle

                background:Rectangle{
                    color:dbTextFieldColor
                }
            }
        }

        Row
        {
            spacing: 10

            Label
            {
                width:nCtrlWidth
                text: "Enter User Name"
                font.pointSize: 12
                color:labeltextcolor
                font.styleName: "Rubik"
            }

            TextField
            {
                id: _tfUserName
                width:nCtrlWidth
                font.pointSize: 12
                enabled: false
                color:comboTextColor
                font.styleName: comboTextFontStyle

                background:Rectangle{
                    color:dbTextFieldColor
                }
            }

            Label
            {
                width:nCtrlWidth
                text: "Enter the Password"
                font.pointSize: 12
                color:labeltextcolor
                font.styleName: "Rubik"
            }

            TextField
            {
                id: _tfPassword
                width: nCtrlWidth
                echoMode: TextInput.Password
                font.pointSize: 12
                enabled: false
                color:comboTextColor
                font.styleName: comboTextFontStyle

                background:Rectangle{
                    color:dbTextFieldColor
                }
            }
        }

        Row
        {
            spacing: 10
            Column
            {
                Label
                {
                    text: ""
                    width:nCtrlWidth
                    font.pixelSize: 12
                    color:labeltextcolor
                    font.styleName: "Rubik"
                }
            }

            Row
            {
                Button
                {
                    width:nCtrlWidth
                    font.pointSize: 12

                    background: Rectangle
                    {
                        color: "#2A354B"      //"navy"
                        radius: 20
                    }

                    contentItem: Text
                    {
                        text: "\t        Refresh"
                        color: "#B2B9C6"        //"white"
                        font.pointSize: 12
                        anchors.horizontalCenter: parent.horizontalCenter
                    }

                    onClicked:
                    {
                        // Reset The ComboBox
                        _comboDbNames.model = []
                        _comboTableNames.model = []

                        // Load Database Names for specific Script Language
                        bEnable = (_comboAuth.currentIndex == 1) ? true : false;
                        _comboDbNames.model    = _excelDbTableModel.getAllDatabasesNames( _comboLang.currentText , _tfServer.text , _tfPortNo.text , _tfUserName.text , _tfPassword.text , bEnable )
                        _comboTableNames.model = _excelDbTableModel.getDatabaseTableNames( _comboLang.currentText , _tfServer.text , _tfPortNo.text , _comboDbNames.currentText ,  _tfUserName.text , _tfPassword.text , bEnable )
                        _tfTableName.text      = _comboTableNames.currentText
                    }
                }
            }
        }

        Row
        {
            spacing: 10

            Label
            {
                width : nCtrlWidth
                text: "Select Database To Export"
                font.pointSize: 12
                color:labeltextcolor
                font.styleName: "Rubik"
            }

            ComboBox // Database Names
            {
                id:_comboDbNames
                width: nCtrlWidth
                font.pointSize: 12
                model: _excelDbTableModel.databaseNames

                background: Rectangle{
                    color:dbcomboboxColor
                }

                contentItem: Text{

                    text: _comboDbNames.currentText
                    color:comboTextColor
                    font.styleName: comboTextFontStyle
                    verticalAlignment: Text.AlignVCenter
                    leftPadding: 10
                }

                onActivated:
                {
                  // Get That Database's All Table Names
                  bEnable = (_comboAuth.currentIndex == 1) ? true : false;
                  _comboTableNames.model = _excelDbTableModel.getDatabaseTableNames( _comboLang.currentText , _tfServer.text, _tfPortNo.text , _comboDbNames.currentText , _tfUserName.text , _tfPassword.text , bEnable );
                  if( _comboDbNames.currentText != "NONE" )
                      _tfTableName.text = _comboTableNames.currentText
                }
            }

            Label
            {
                width: nCtrlWidth
                text: "Select Table Name To Export"
                font.pointSize: 12
                color:labeltextcolor
                font.styleName: "Rubik"
            }

            ComboBox
            {
                id:_comboTableNames
                width: nCtrlWidth
                font.pointSize: 12


                background: Rectangle{
                    color:dbcomboboxColor
                }

                contentItem: Text{

                    text: _comboTableNames.currentText
                    color:comboTextColor
                    font.styleName: comboTextFontStyle
                    verticalAlignment: Text.AlignVCenter
                    leftPadding: 10
                }

                model: ListModel
                {
                    ListElement { text: "NONE" }
                    Component.onCompleted:
                    {
                        bEnable = (_comboAuth.currentIndex == 1) ? true : false;

                        var items = _excelDbTableModel.getDatabaseTableNames( _comboLang.currentText , _tfServer.text , _tfPortNo.text , _comboDbNames.currentText , _tfUserName.text , _tfPassword.text , bEnable )

                        for( var i = 0; i < items.length; i++ )
                        {
                            append( { text: items[i] } )
                        }
                    }
                }


                onActivated:
                {
                   _excelDbTableModel.getSelTableName( _comboTableNames.currentText )
                   _tfTableName.text = _comboTableNames.currentText
                }
            }
        }

        Row
        {
            spacing: 10

            Label
            {
                width:nCtrlWidth
                text: "Select Export Database Type"
                font.pointSize: 12
                color:labeltextcolor
                font.styleName: "Rubik"
            }

            ComboBox
            {
                id:_comboDbTypes
                width:nCtrlWidth
                font.pointSize: 12
                model: ["MS EXCEL", "MS ACCESS 2003", "MS ACCESS 2007", "XML", "JASON", "CSV" ]


                background: Rectangle{
                    color:dbcomboboxColor
                }

                contentItem: Text{

                    text: _comboDbTypes.currentText
                    color:comboTextColor
                    font.styleName: comboTextFontStyle
                    verticalAlignment: Text.AlignVCenter
                    leftPadding: 10
                }
            }

            Label
            {
                width:nCtrlWidth
                text: "Enter New Table Name"
                font.pointSize: 12
                color:labeltextcolor
                font.styleName: "Rubik"
            }

            TextField
            {
                id:_tfTableName
                width:nCtrlWidth
                placeholderText: "Enter Table Name"
                font.pointSize: 12
                color:comboTextColor
                font.styleName: comboTextFontStyle

                background:Rectangle{
                    color:dbTextFieldColor
                }
            }
        }

        Row
        {
            spacing: 10
            Column
            {
                Label
                {
                    text: ""
                    width:nCtrlWidth
                    font.pixelSize: 12
                    color:labeltextcolor
                    font.styleName: "Rubik"
                }
            }

            Column
            {
                Button
                {
                    width:nCtrlWidth
                    font.pointSize: 12

                    background: Rectangle
                    {
                        color: "#2A354B"
                        radius: 20
                    }

                    contentItem: Text
                    {
                        text: "               Export Database"
                        color: "#B2B9C6"
                        font.pointSize: 12
                        anchors.horizontalCenter: parent.horizontalCenter
                    }

                    onClicked:
                    {
                        // Add export logic here
                        console.log("Exporting database...")

                        // Insert Columns And Table Contents into tableView
                        bEnable = (_comboAuth.currentIndex == 1) ? true : false;
                        _lblResult.text = _excelDbTableModel.exportDatabase( _comboLang.currentText , _tfServer.text , _tfPortNo.text , _tfUserName.text , _tfPassword.text , _comboDbNames.currentText , _comboTableNames.currentText , _comboDbTypes.currentText , _tfTableName.text , bEnable )
                    }
                }
            }
        }

        Row
        {
            spacing: 10
            Column
            {
                Label
                {
                    id: _result
                    text: " RESULT :"
                    width:nCtrlWidth
                    height :40
                    font.pointSize: 12
                    color : "#B2B9C6"       //"navy"
                    background:Rectangle
                    {
                        color: "#2A354B"        //"light blue"
                        anchors.fill:parent
                    }
                }
            }

            Column
            {
                Label
                {
                    id: _lblResult
                    text: ""
                    height :40
                    width:nCtrlWidth * 3 + 20
                    font.pointSize: 12
                    color : "#2A354B"
                    background:Rectangle
                    {
                        color: "#010919"
                        anchors.fill:parent
                    }
                }
            }
        }
    }
}

}
