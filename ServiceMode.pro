QT += quick
QT += widgets
QT += sql
QT += concurrent
QT += core gui serialport

#include "C:\\QXlsx"
include("C:\QXlsx-master\\QXlsx-master\QXlsx\QXlsx.pri")

# You can make your code fail to compile if it uses deprecated APIs.
# In order to do so, uncomment the following line.
#DEFINES += QT_DISABLE_DEPRECATED_BEFORE=0x060000    # disables all the APIs deprecated before Qt 6.0.0

SOURCES += \
        bomreport.cpp \
        cexceldatabase.cpp \
        cprediction.cpp \
        data.cpp \
        databasemanager.cpp \
        eventlogtablemodel.cpp \
        exceldbtablemodel.cpp \
        from_firmware_temp.cpp \
        healthinfo.cpp \
        logController.cpp \
        logevent.cpp \
        loginfo.cpp \
        logself.cpp \
        main.cpp \
        packet_1.cpp \
        packet_2.cpp \
        pneumatics.cpp \
        servicemodetablemodel.cpp \
        settings.cpp \
        systemlogtablemodel.cpp

RESOURCES += qml.qrc \
    images.qrc



# Additional import path used to resolve QML modules in Qt Creator's code model
QML_IMPORT_PATH =

# Additional import path used to resolve QML modules just for Qt Quick Designer
QML_DESIGNER_IMPORT_PATH =

# Default rules for deployment.
qnx: target.path = /tmp/$${TARGET}/bin
else: unix:!android: target.path = /opt/$${TARGET}/bin
!isEmpty(target.path): INSTALLS += target

HEADERS += \
 #   ../Analysedata/Analysedata_global.h \
  #  ../Analysedata/analysedata.h \
   # ../Analysedata/readdatafromdb.h \
    IAutoFilterT.h \
    IBookT.h \
    IConditionalFormatT.h \
    IConditionalFormattingT.h \
    ICorePropertiesT.h \
    IFilterColumnT.h \
    IFontT.h \
    IFormControlT.h \
    IFormatT.h \
    IRichStringT.h \
    ISheetT.h \
    ITableT.h \
    bomreport.h \
    cexceldatabase.h \
    cprediction.h \
    data.h \
    databasemanager.h \
    enum.h \
    eventlogtablemodel.h \
    exceldbtablemodel.h \
    from_firmware_temp.h \
    healthinfo.h \
    logController.h \
    logevent.h \
    loginfo.h \
    logself.h \
    packet_1.h \
    packet_2.h \
    pneumatics.h \
    servicemodetablemodel.h \
    settings.h \
    systemlogtablemodel.h


INCLUDEPATH += $$PWD/../build-Analysedata-Desktop_Qt_5_15_2_MinGW_64_bit_qt_qt5-Debug/debug
DEPENDPATH += $$PWD/../build-Analysedata-Desktop_Qt_5_15_2_MinGW_64_bit_qt_qt5-Debug/debug

INCLUDEPATH += $$PWD/../build-Analysedata-Desktop_Qt_5_15_2_MinGW_64_bit_qt_qt5-Release/release
DEPENDPATH += $$PWD/../build-Analysedata-Desktop_Qt_5_15_2_MinGW_64_bit_qt_qt5-Release/release

DISTFILES += \
    AutoDetect.qml \
    C:/QXlsx/QXlsx.pri \
    Images/VasmedLogoT.png \
    LeftMenu.qml \
    LiveDiagnosticScreen.qml \
    LiveScreen.qml \
    ManualSettings.qml \
    Pneumatics.qml \
    PredictionReport.qml \
    RaiseAComplaint.qml \
    Reports.qml \
    ServiceLiveConnect.qml \
    SystemInformation.qml \
    SystemLogs.qml

# win32:CONFIG(release, debug|release): LIBS += -L$$PWD/../release/ -llibxl64
# else:win32:CONFIG(debug, debug|release): LIBS += -L$$PWD/../debug/ -llibxl64
# else:unix: LIBS += -L$$PWD/../ -llibxl64

# INCLUDEPATH += $$PWD/''
# DEPENDPATH += $$PWD/''

# win32:CONFIG(release, debug|release): LIBS += -L$$PWD/../release/ -llibxl32
# else:win32:CONFIG(debug, debug|release): LIBS += -L$$PWD/../debug/ -llibxl32
# else:unix: LIBS += -L$$PWD/../ -llibxl32

# INCLUDEPATH += $$PWD/.
# DEPENDPATH += $$PWD/.
