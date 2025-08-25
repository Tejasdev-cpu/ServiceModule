import QtQuick 2.15
import QtCharts 2.15
import QtQuick.Controls 2.15
import QtQuick.Window 2.15
import Data 1.0
// import plot_graphs 1.0


// Window
// {
//     id:_root
//     height:1080
//     width:1920
//     color:rect_main_color
//     visible:true
//     title: "Hello World"
Rectangle{
      height:1080
      width:1520
      color:rect_main_color
      visible:true
      anchors.left: parent.left
      anchors.leftMargin: 300
      property bool   isSelfStartTest: true
      property string startCommandValue :""
      property int    startCondition:0





      function updateStartFunction()
      {
          console.log("start clicked");


          switch(startCondition)
          {
          case 1:
              startCommandValue="start"
              break;
          default:
              startCommandValue="pause"
              break;

          }
          // _portcomm.ProcessCommand("Start");
          intimateMiddlewareRegardsControlPocket();
      }

      function intimateMiddlewareRegardsControlPocket()
      {
          obj_Data.sendDatatoUsb(startCommandValue);
          // _portcomm.ProcessCommand("Start");
      }


      Data
      {
          id:obj_Data
      }


      Component.onCompleted:
      {
          popup_selfTest.open()
        obj_Data.procedurelist()



      }
      Item {
          id: overlay
          anchors.fill: parent
      }




      property string rect_main_color: "#010919"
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
      property string font_family: "Rubik"
      property string onClicked_Menucolor_Mint:"#3eb489"

      property real rect_control_btn_height:80
      property real rect_control_btn_width:160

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

      Popup
      {
       id:popup_selfTest
       height:700
       width:1100

       background: Rectangle
       {

           color:rect_body_color
           opacity: 0.6

       }

       Rectangle
       {
           height: 60
           width:130
           color:"#6A80B9"
           anchors.centerIn: parent
           Text
           {
               text:"SKIP"
               anchors.centerIn: parent
               font.pixelSize: 18
               font.family: font_family
               color: txt_color
           }

           MouseArea
           {
               anchors.fill: parent
               onClicked:
               {
                      // obj_Data.fetchRecordsFromTable("TblPkt1_210125_180240")
                   // _portcomm.ProcessCommand("Start");
                   // obj_data.sendDatatoUsb("Sst1\r")

                   obj_Data.sendDatatoUsb("Sfw\r");
                   popup_selfTest.close()

               }
           }
        }
      }






      Column{//CONTROLS
          id:column_controls
          spacing:4
          anchors.top: parent.top
          anchors.topMargin: 60
          Rectangle{//start
              id:startButton
              height:rect_control_btn_height
              width:rect_control_btn_width
              radius:10
              visible:startCondition==0?true:false;
              color: rect_body_color
              property bool isStartEnabled: true
              Text {
                  id: start_text
                  text: qsTr("Start")
                  color: txt_color
                  font.family: font_family
                  font.pixelSize: font_pixel_size
                  anchors.bottom: start_text.visible ? parent.bottom : undefined
                  anchors.bottomMargin:start_text.visible ? 48 : 0
                  anchors.horizontalCenter: parent.horizontalCenter
              }

              Image
              {
                  id: start_img_yellow
                  // source: "qrc:/Images/Vector.png"
                  visible: true
                  height: 20
                  width:20
                  x:  start_text.visible ? 70 : 0
                  anchors.bottom: start_text.top
                  anchors.bottomMargin: 5
                  anchors
                  {
                      bottom : start_text.visible ? start_text.top : undefined
                  }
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

                  }
              }
          }
          Rectangle {
              id: resume_rect
              height:rect_control_btn_height
              width:rect_control_btn_width
              color: rect_body_color
              radius: 4
              visible: startCondition==2?true:false;
              Text {
                  id: resume_text
                  text: qsTr("Resume")
                  color: txt_color
                  font.family: font_family
                  font.pixelSize: font_pixel_size
                  // anchors.centerIn: parent
                  anchors.horizontalCenter: parent.horizontalCenter
                  anchors.bottom: parent.bottom
                  anchors.bottomMargin:48
              }
              Image {
                  id: resume_img
                  // source: "qrc:/Images/Vector.png"
                  visible: true
                  x:  resume_text.visible ? 75 : 0
                  y:  resume_text.visible ? 49.03 : 0
                  anchors {
                      bottom : resume_text.visible ? resume_text.top : undefined
                  }
              }
              Image {
                  id: resume_img1
                  // source: "qrc:/Images/Vector (1).png"
                  visible: true
                  x:  resume_text.visible ? 63 : 0
                  y:  resume_text.visible ? 49 : 0
                  anchors {
                      bottom : resume_text.visible ? resume_text.top : undefined
                  }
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
              color: rect_body_color
              radius: 4
              visible: startCondition==1?true:false;
              Text {
                  id: pause_text
                  text: qsTr("Pause")
                  color: txt_color
                  font.family: font_family
                  font.pixelSize: font_pixel_size
                  anchors.horizontalCenter: parent.horizontalCenter
                  anchors.bottom: parent.bottom
                  anchors.bottomMargin: 46
              }
              Image {
                  id: pause_img
                  // source: "qrc:/Images/pause-button.png"
                  visible: true
                  x:  pause_text.visible ? 65 : 0
                  anchors.bottom: pause_text.top
                  anchors.bottomMargin: 5
                  anchors {
                      bottom : pause_text.visible ? pause_text.top : undefined
                  }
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
              color: rect_body_color
              radius: 10
              visible: startCondition!=0?(inStartMenuClicked==true?true:false):false
              Text {
                  id: stop_text
                  text: qsTr("Stop")
                  color: txt_color
                  font.family: font_family
                  font.pixelSize: font_pixel_size
                  anchors.horizontalCenter: parent.horizontalCenter
                  anchors.bottom: parent.bottom
                  anchors.bottomMargin: 46

              }
              Image {
                  id: stop_img
                  // source: "qrc:/Images/stop-button .png"
                  visible: true
                  x:  stop_text.visible ? 65 : 0
                  anchors {
                      bottom : stop_text.visible ? stop_text.top : undefined

                  }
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
                          // obj_graphs.stopBtnPressed()
                      }
                  }
              }
          }
  }


  }

