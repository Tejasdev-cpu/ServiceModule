import QtQuick 2.15
import QtQuick.Window 2.15
import QtQuick.Controls 2.15


Popup{
    id:popup
    width:0
    height:0
    padding:0
    leftPadding:280
    topPadding: 90
    closePolicy: Popup.CloseOnEscape | Popup.CloseOnPressOutside

    enter: Transition {
          NumberAnimation {
              property: "opacity"
              from: 0
              to: 1
              duration: 100
              easing.type: Easing.InOutQuad
          }
      }

      // exit: Transition {
      //     NumberAnimation {
      //         property: "opacity"
      //         from: 1
      //         to: 0
      //         duration: 200
      //         easing.type: Easing.InOutQuad
      //     }
      // }

      function openPage(name, path) {
          var component = Qt.createComponent(path)
          if (component.status === Component.Ready) {
              var popupInstance = component.createObject(mainWindow.contentItem)
              popupInstance.open()
          }
      }

    Column{
        spacing:10
        padding:10
        anchors.fill:parent

         Repeater{
             model:[
                 { name:"Live Diagnostic", icon:"qrc:/Images1/signal-stream.png", path:"qrc:/Pneumatics.qml"},
                 { name:"Test Lung Simulation", icon:"qrc:/Images1/spirometry.png",path:""},
                 { name:"Manual Testing", icon:"qrc:/Images1/search.png",path:""},
                 { name:"Remote Diagnostic", icon:"qrc:/Images1/remote-access.png",path:""}
                 ]



             delegate:Rectangle {
                 width: 260
                 height: 170
                 color: pressed ? "#3EB489" : (hovered ? "#3eb489" : "#1A2230")
                 border.color: (hovered || pressed) ? "white" : "transparent"
                 radius: 10

                 // gradient: Gradient {
                 //        GradientStop { position: 0.0; color: "#1A2330" }
                 //        GradientStop { position: 1.0; color: "#2E3A4F"}
                 //    }

                 property bool hovered: false
                 property bool pressed: false

                 MouseArea {
                     anchors.fill: parent
                     hoverEnabled: true
                     onEntered: parent.hovered = true
                     onExited: parent.hovered = false
                     onPressed: parent.pressed = true
                     onReleased: parent.pressed = false
                     onClicked: {
                         openPage(modelData.name, modelData.path)
                         popup.close()
                     }

                 }

                 Column {
                     anchors.centerIn: parent
                     spacing: 10

                      Image {
                          id: iconImage
                          source: modelData.icon
                          width: 38
                          height: 38
                          fillMode: Image.PreserveAspectFit
                          anchors.horizontalCenter: parent.horizontalCenter
                          }
                       Text {
                          text: modelData.name
                          color: "#B2B9C6"
                          font.pixelSize: 23
                          font.styleName: "rubik"
                            }

                        }
                 }
        }
    }

}



