import QtQuick 2.15
import QtQuick.Window 2.15
import QtQuick.Controls 2.4
import QtQuick.Layouts 1.15
import QtGraphicalEffects 1.15
import QtQuick.Dialogs 1.3
import DatabaseManager 1.0




Window {
    width: 1920
    height: 1080
    visible: true
    id: mainWindow
    title: qsTr("Service Mode")
    color: rect_main_color
    flags: Qt.Window | Qt.WindowTitleHint | Qt.WindowCloseButtonHint |Qt.FramelessWindowHint

    property color grid_clr:"#B2B8C2"
    property string rect_body_color:"#1A2230"
    property string rect_main_color: "#010919"
    property real grid_width: 260
    property real grid_height: 170
    property string currentPage: ""
    property string previousPage: ""
    property bool isProductSaved: false
    property string currentTime: ""
    property string currentDate: ""

    Timer {
           interval: 1000
           running: true
           repeat: true
           onTriggered: {
               let now = new Date()
               currentTime = now.toLocaleTimeString()
               currentDate = now.toLocaleDateString()
           }
       }

       Row {
           // anchors.centerIn: parent
           spacing: 10
           anchors.right:parent.right
           anchors.rightMargin:  250
           anchors.top:parent.top
           anchors.topMargin:10

               Text {
                   text: "Time: " + currentTime
                   font.pixelSize: 24
                   color: "#B2B9C6"
               }

               Text {
                   text: "Date: " + currentDate
                   font.pixelSize: 24
                   color: "#B2B9C6"
               }
       }

    Rectangle{
        height:50
        width : 400
        anchors.top: parent.top
        anchors.topMargin: 0
        anchors.left: parent.left
        anchors.leftMargin: 1600
        color:"transparent"

        Image{
            source: "qrc:/Images/VasmedLogoT.png"
            anchors.centerIn: parent
            fillMode: Image.PreserveAspectFit
            height:50
            width : 400
        }
    }

    Loader
    {
        id: loader
    }


    Rectangle{
        height : 54
        width : 400
        color:"#1A2230"
        radius:10

        Text{
            text:"Service Mode"
            anchors.centerIn: parent
            font.pixelSize: 28
            font.styleName: "Rubik"
            color:"#B2B9C6"
        }
    }

    function openPage(name, path) {
        var component = Qt.createComponent(path)
        if (component.status === Component.Ready) {
            var popupInstance = component.createObject(mainWindow.contentItem)
            popupInstance.open()
        }
    }
    Column {
        id:grid_rec
        // columns: 5
        spacing: 10
        leftPadding: 10
        topPadding: 100
        Repeater {
            model: [
                { name: "Auto Detect", icon: "qrc:/Images/settings.png",path:"qrc:/AutoDetectPopup.qml" },
                // { name: "Live Diagnostic", icon: "qrc:/Images/signal-stream.png",path:"qrc:/Pneumatics.qml" },
                // { name: "'Test Lung'\nSimulation", icon: "qrc:/Images/spirometry.png",path:"qrc:/Pneumatics.qml" },
                // { name: "Manual Testings", icon: "qrc:/Images/search.png",path:"qrc:/ExcelDbTest.qml" },
                // { name: "Remote Diagnostic", icon: "qrc:/Images/remote-access.png",path:"" },
                { name: "       Database:\nExport and Settings", icon: "qrc:/Images/export.png",path:"qrc:/ExcelDbTest.qml" },
                { name: "Reports", icon: "qrc:/Images/report (1).png",path:"qrc:/ReportsPopup.qml" },
                { name: "Reliability Prediction", icon: "qrc:/Images/prediction.png",path:"qrc:/reliabilityPredictionPopup.qml" },
                { name: "Product Entry", icon: "qrc:/Images/log-in.png",path:"qrc:/ProductEntry.qml" }

                // { name: "Aplication Update", icon: "qrc:/Images/application.png",path:"qrc:/ExcelDbTest.qml" },
                // { name: "System Information", icon: "qrc:/Images/info.png",path:"qrc:/SystemInformation.qml" },
                // { name: "Repairing Service", icon: "qrc:/Images/repairing-service.png",path:"" },
                // { name: "Logs", icon: "qrc:/Images/logout.png",path:"qrc:/LogMenus.qml" },
                // { name: "Close", icon: "qrc:/Images/cross.png",path:"" }

            ]
            Rectangle {
                width: grid_width
                height: grid_height
                color: pressed ? "#3EB489" : (hovered ? "#3eb489" : rect_body_color)
                 border.color: (hovered || pressed) ? "white" : "transparent"

                radius: 10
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
                    }
                }
 //                        console.log("Clicked:", modelData.name)
 //                        if (modelData.name === "Close") {
 //                            Qt.quit();
 //                        } else {
 //                            var popupcomponent = Qt.createComponent(modelData.path);
 //                            loader.sourceComponent = popupcomponent;

 //                            // Set currentPage here
 //                            if (modelData.name === "Product Entry") {
 //                                currentPage = "ProductEntry";
 //                                isProductSaved = false; // reset when entering
 //                                var popupcomponent = Qt.createComponent(modelData.path);
 //                                if (popupcomponent.status === Component.Ready) {
 //                                    loader.sourceComponent = popupcomponent;
 //                                    grid_rec.visible = false;
 //                                    img_back.visible = true;

 //                                    // Wait and connect to save signal
 //                                    Qt.callLater(function() {
 //                                        if (loader.item && loader.item.saveDone) {
 //                                            loader.item.saveDone.connect(function() {
 //                                                console.log("Save complete, setting isProductSaved = true");
 //                                                isProductSaved = true;
 //                                            });
 //                                        }
 //                                    });
 //                                }
 //                            }
 //                            else if (modelData.name === "Pneumatics") {
 //                                currentPage = "Pneumatics";
 //                            }else if (modelData.name === "Auto Detect") {
 //                                currentPage = "AutoDetect";
 //                                var popupcomponent = Qt.createComponent(modelData.path);
 //                                if (popupcomponent.status === Component.Ready) {
 //                                    loader.sourceComponent = popupcomponent;
 //                                    grid_rec.visible = false;
 //                                    img_back.visible = true;

 //                                    // Wait until AutoDetect is loaded
 //                                    Qt.callLater(function() {
 //                                        if (loader.item && loader.item.startTestClicked) {
 //                                            loader.item.startTestClicked.connect(function() {
 //                                                // Track where the user came from
 //                                                previousPage = "AutoDetect";
 //                                                currentPage = "Pneumatics";
 //                                                loader.source = "qrc:/Pneumatics.qml";
 //                                            });
 //                                        }
 //                                    });
 //                                }
 //                            }
 // else {
 //                                currentPage = "";  // Or some default/fallback page
 //                            }


 //                            grid_rec.visible = false;
 //                            img_back.visible = true;
 //                        }
 //                    }

 //                }

                Item {
                    id: contentItem
                   // anchors.centerIn: parent
                    width: parent.width
                    height: parent.height

                    Column {
                        anchors.centerIn: parent
                        spacing: 8

                        Image {
                            id: iconImage
                            source: modelData.icon
                            width: 38
                            height: 38
                            fillMode: Image.PreserveAspectFit
                            anchors.horizontalCenter: parent.horizontalCenter

                            layer.enabled: modelData.name !== "Close" && (hovered || pressed)
                            layer.effect: ColorOverlay {
                                color: "white"
                            }
                        }

                        Text {
                            text: modelData.name
                            color: "#B2B9C6"
                            font.pixelSize: 23
                           font.styleName: "Rubik"
                        }
                    }
                }
            }
        }
    }
//     Button{
//         id:btn_close
//         visible: false
//         anchors.top: parent.top
//         anchors.topMargin: 10
//         anchors.right: parent.right
//         anchors.rightMargin: 10
//         width:30
//         height:30
//         Text{
//             text:"x"
//             // font.bold: true
//             font.pointSize: 16
//             color:"red"
//             anchors.centerIn: parent
//         }
// background: Rectangle{
//     color:"transparent"
//     border.color:"red"
//     radius:100

//     }
// onClicked: {
//     Qt.quit();
// }
//     }



    MessageDialog {
        id: confirmBackDialog
        title: "Confirm Exit"
        text: "Data is not saved. Are you sure you want to go back?"
        standardButtons: StandardButton.Ok | StandardButton.Cancel

        onAccepted: {
            // User confirmed navigation
            loader.sourceComponent = null;
            grid_rec.visible = true;
            img_back.visible = false;
        }

        onRejected: {
            // User cancelled → stay on same page (do nothing)
        }
    }

    // Image {
    //     id: img_back
    //     visible: false
    //     anchors.top: parent.top
    //     anchors.topMargin: 10
    //     anchors.left: parent.left
    //     anchors.leftMargin: 10
    //     source: "qrc:/Images1/back-button.png"

    //     MouseArea {
    //         anchors.fill: parent
    //         MouseArea {
    //             anchors.fill: parent
    //             onClicked: {
    //                 if (currentPage === "ProductEntry") {
    //                     confirmBackDialog.open();
    //                 } else {
    //                     loader.sourceComponent = null;
    //                     grid_rec.visible = true;
    //                     img_back.visible = false;
    //                 }
    //             }
    //         }

    //     }
    // }
    Image {
        id: img_back
        visible: false
        anchors.top: parent.top
        anchors.topMargin: 10
        anchors.left: parent.left
        anchors.leftMargin: 10
        source: "qrc:/Images1/back-button.png"

        MouseArea {
            anchors.fill: parent
            onClicked: {
                if (currentPage === "ProductEntry") {
                    if (!isProductSaved) {
                        confirmBackDialog.open();
                    } else {
                        loader.sourceComponent = null;
                        grid_rec.visible = true;
                        img_back.visible = false;
                        isProductSaved = false;
                    }
                } else if (currentPage === "Pneumatics" && previousPage === "AutoDetect") {
                    currentPage = "AutoDetect";
                    loader.source = "qrc:/AutoDetect.qml";
                    previousPage = "";
                } else {
                    loader.sourceComponent = null;
                    grid_rec.visible = true;
                    img_back.visible = false;
                }
            }
        }
    }
    }




// import QtQuick 2.15
// import QtQuick.Window 2.15
// import QtQuick.Controls 2.4
// import QtQuick.Layouts 1.15
// import QtGraphicalEffects 1.15
// import QtQuick.Dialogs 1.3



// Window {
//     width: 1920
//     height: 1080
//     id:mainWindow
//     visible: true
//     title: qsTr("Service Mode")
//     color: rect_main_color
//     flags: Qt.Window | Qt.WindowTitleHint | Qt.WindowCloseButtonHint

//     property color grid_clr:"#B2B8C2"
//     property string rect_body_color:"#1A2230"
//     property string rect_main_color: "#010919"
//     property real grid_width: 280
//     property real grid_height: 200
//     property string currentPage: ""
//     property string previousPage: ""
//     property bool isProductSaved: false

//     function openPage(name, path) {
//             var component = Qt.createComponent(path)
//             if (component.status === Component.Ready) {
//                 var popupInstance = component.createObject(mainWindow)
//                 popupInstance.open()
//             }
//         }


//     Loader
//     {
//         id: loader
//     }
//     Grid {
//         id:grid_rec
//         columns: 5
//         spacing: 30
//         anchors.centerIn: parent
//         Repeater {
//             model: [
//                 { name: "Auto Detect", icon: "qrc:/Images/settings.png",path:"qrc:/AutoDetect.qml" },
//                 { name: "Live Diagnostic", icon: "qrc:/Images/signal-stream.png",path:"qrc:/Pneumatics.qml" },
//                 { name: "'Test Lung'\nSimulation", icon: "qrc:/Images/spirometry.png",path:"qrc:/Pneumatics.qml" },
//                 { name: "Manual Testings", icon: "qrc:/Images/search.png",path:"qrc:/ExcelDbTest.qml" },
//                 { name: "Remote Diagnostic", icon: "qrc:/Images/remote-access.png",path:"" },
//                 { name: "Reliability Prediction", icon: "qrc:/Images/prediction.png",path:"qrc:/PredReliability.qml" },
//                 { name: "Product Entry", icon: "qrc:/Images/log-in.png",path:"qrc:/ProductEntry.qml" },
//                 { name: "Database:\nExport and Settings", icon: "qrc:/Images/export.png",path:"qrc:/ExcelDbTest.qml" },
//                 { name: "Aplication Update", icon: "qrc:/Images/application.png",path:"qrc:/ExcelDbTest.qml" },
//                 { name: "System Information", icon: "qrc:/Images/info.png",path:"qrc:/SystemInformation.qml" },
//                 { name: "Repairing Service", icon: "qrc:/Images/repairing-service.png",path:"" },

//                 { name: "Reports", icon: "qrc:/Images/report (1).png",path:"qrc:/Reports.qml" },
//                 { name: "Logs", icon: "qrc:/Images/logout.png",path:"qrc:/LogMenus.qml" },
//                 { name: "Close", icon: "qrc:/Images/cross.png",path:"" }

//             ]
//             Rectangle {
//                 width: grid_width
//                 height: grid_height
//                 color: pressed ? "#3EB489" : (hovered ? "#3eb489" : rect_body_color)
//                  border.color: (hovered || pressed) ? "white" : "transparent"

//                 radius: 20
//                 property bool hovered: false
//                 property bool pressed: false
//                 MouseArea {
//                     anchors.fill: parent
//                     hoverEnabled: true

//                     onEntered: parent.hovered = true
//                     onExited: parent.hovered = false
//                     onPressed: parent.pressed = true
//                     onReleased: parent.pressed = false
//                     onClicked: {
//                         openPage(modelData.name, modelData.path)
//                     }

//  //                        console.log("Clicked:", modelData.name)
//  //                        if (modelData.name === "Close") {
//  //                            Qt.quit();
//  //                        } else {
//  //                            var popupcomponent = Qt.createComponent(modelData.path);
//  //                            loader.sourceComponent = popupcomponent;

//  //                            // Set currentPage here
//  //                            if (modelData.name === "Product Entry") {
//  //                                currentPage = "ProductEntry";
//  //                                isProductSaved = false; // reset when entering
//  //                                var popupcomponent = Qt.createComponent(modelData.path);
//  //                                if (popupcomponent.status === Component.Ready) {
//  //                                    loader.sourceComponent = popupcomponent;
//  //                                    grid_rec.visible = false;
//  //                                    img_back.visible = true;

//  //                                    // Wait and connect to save signal
//  //                                    Qt.callLater(function() {
//  //                                        if (loader.item && loader.item.saveDone) {
//  //                                            loader.item.saveDone.connect(function() {
//  //                                                console.log("Save complete, setting isProductSaved = true");
//  //                                                isProductSaved = true;
//  //                                            });
//  //                                        }
//  //                                    });
//  //                                }
//  //                            }
//  //                            else if (modelData.name === "Pneumatics") {
//  //                                currentPage = "Pneumatics";
//  //                            }else if (modelData.name === "Auto Detect") {
//  //                                currentPage = "AutoDetect";
//  //                                var popupcomponent = Qt.createComponent(modelData.path);
//  //                                if (popupcomponent.status === Component.Ready) {
//  //                                    loader.sourceComponent = popupcomponent;
//  //                                    grid_rec.visible = false;
//  //                                    img_back.visible = true;

//  //                                    // Wait until AutoDetect is loaded
//  //                                    Qt.callLater(function() {
//  //                                        if (loader.item && loader.item.startTestClicked) {
//  //                                            loader.item.startTestClicked.connect(function() {
//  //                                                // Track where the user came from
//  //                                                previousPage = "AutoDetect";
//  //                                                currentPage = "Pneumatics";
//  //                                                loader.source = "qrc:/Pneumatics.qml";
//  //                                            });
//  //                                        }
//  //                                    });
//  //                                }
//  //                            }
//  // else {
//  //                                currentPage = "";  // Or some default/fallback page
//  //                            }


//  //                            grid_rec.visible = false;
//  //                            img_back.visible = true;
//  //                        }
//  //                    }

//                 }

//                 Item {
//                     id: contentItem
//                     anchors.centerIn: parent
//                     width: parent.width
//                     height: parent.height

//                     Row {
//                         anchors.centerIn: parent
//                         spacing: 8

//                         Image {
//                             id: iconImage
//                             source: modelData.icon
//                             width: 38
//                             height: 38
//                             fillMode: Image.PreserveAspectFit

//                             layer.enabled: modelData.name !== "Close" && (hovered || pressed)
//                             layer.effect: ColorOverlay {
//                                 color: "white"
//                             }
//                         }

//                         Text {
//                             text: modelData.name
//                             color: "white"
//                             font.pixelSize: 23
//                             anchors.top: parent.top
//                             anchors.topMargin: 4
//                         }
//                     }
//                 }
//             }
//         }
//     }
// //     Button{
// //         id:btn_close
// //         visible: false
// //         anchors.top: parent.top
// //         anchors.topMargin: 10
// //         anchors.right: parent.right
// //         anchors.rightMargin: 10
// //         width:30
// //         height:30
// //         Text{
// //             text:"x"
// //             // font.bold: true
// //             font.pointSize: 16
// //             color:"red"
// //             anchors.centerIn: parent
// //         }
// // background: Rectangle{
// //     color:"transparent"
// //     border.color:"red"
// //     radius:100

// //     }
// // onClicked: {
// //     Qt.quit();
// // }



// //     }
//     MessageDialog {
//         id: confirmBackDialog
//         title: "Confirm Exit"
//         text: "Data is not saved. Are you sure you want to go back?"
//         standardButtons: StandardButton.Ok | StandardButton.Cancel

//         onAccepted: {
//             // User confirmed navigation
//             loader.sourceComponent = null;
//             grid_rec.visible = true;
//             img_back.visible = false;
//         }

//         onRejected: {
//             // User cancelled → stay on same page (do nothing)
//         }
//     }

//     // Image {
//     //     id: img_back
//     //     visible: false
//     //     anchors.top: parent.top
//     //     anchors.topMargin: 10
//     //     anchors.left: parent.left
//     //     anchors.leftMargin: 10
//     //     source: "qrc:/Images1/back-button.png"

//     //     MouseArea {
//     //         anchors.fill: parent
//     //         MouseArea {
//     //             anchors.fill: parent
//     //             onClicked: {
//     //                 if (currentPage === "ProductEntry") {
//     //                     confirmBackDialog.open();
//     //                 } else {
//     //                     loader.sourceComponent = null;
//     //                     grid_rec.visible = true;
//     //                     img_back.visible = false;
//     //                 }
//     //             }
//     //         }

//     //     }
//     // }
//     Image {
//         id: img_back
//         visible: false
//         anchors.top: parent.top
//         anchors.topMargin: 10
//         anchors.left: parent.left
//         anchors.leftMargin: 10
//         source: "qrc:/Images1/back-button.png"

//         MouseArea {
//             anchors.fill: parent
//             onClicked: {
//                 if (currentPage === "ProductEntry") {
//                     if (!isProductSaved) {
//                         confirmBackDialog.open();
//                     } else {
//                         loader.sourceComponent = null;
//                         grid_rec.visible = true;
//                         img_back.visible = false;
//                         isProductSaved = false;
//                     }
//                 } else if (currentPage === "Pneumatics" && previousPage === "AutoDetect") {
//                     currentPage = "AutoDetect";
//                     loader.source = "qrc:/AutoDetect.qml";
//                     previousPage = "";
//                 } else {
//                     loader.sourceComponent = null;
//                     grid_rec.visible = true;
//                     img_back.visible = false;
//                 }
//             }
//         }
//     }
//     }

