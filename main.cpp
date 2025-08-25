#include <QGuiApplication>
#include <QQmlApplicationEngine>

#include "cprediction.h"
#include "servicemodetablemodel.h"
#include "exceldbtablemodel.h"

#include "logController.h"
#include "settings.h"
#include "databasemanager.h"
#include "systemlogtablemodel.h"
#include "pneumatics.h"
#include "loginfo.h"
logInfo currentLogInfo;
#include "data.h"
#include "eventlogtablemodel.h"
#include "logevent.h"
#include "logself.h"
#include "bomreport.h"

//#include "../Analysedata/analysedata.h"


int main(int argc, char *argv[])
{
#if QT_VERSION < QT_VERSION_CHECK(6, 0, 0)
    QCoreApplication::setAttribute(Qt::AA_EnableHighDpiScaling);
    QCoreApplication::setAttribute(Qt::AA_UseOpenGLES );
#endif

    QGuiApplication app(argc, argv);
    QGuiApplication::setApplicationName("Service Mode");
    QQmlApplicationEngine engine;

    qmlRegisterType<ServiceModeTableModel>( "ServiceModeTableModel", 1 , 0 , "ServiceModeTableModel" );
    qmlRegisterType<ExcelDbTableModel>( "ExcelDbTableModel", 1 , 0 , "ExcelDbTableModel" );
    qmlRegisterType<CPrediction>( "CPredict",1,0,"CPrediction" );
    qmlRegisterType<LogController>("LogData", 1, 0, "LogController");
    qmlRegisterType<Settings>("SettingData", 1, 0, "Settings");
    qmlRegisterType<Eventlogtablemodel>("Eventlogtablemodel", 1, 0, "Eventlogtablemodel");
    qmlRegisterType<Data>("Data", 1, 0, "Data");
    qmlRegisterType<LogEvent>("LogEvent", 1, 0, "LogEvent");
    qmlRegisterType<LogSelf>("LogSelf", 1, 0, "LogSelf");

    qmlRegisterType<SystemLogTableModel>("SystemLogTableModel", 1, 0, "SystemLogTableModel");
    qmlRegisterType<Bomreport>("Bomreport", 1, 0, "Bomreport");

    qmlRegisterType<Pneumatics>("Pneumatics", 1, 0, "PneumaticsLog");
    qmlRegisterSingletonType<databaseManager>("DatabaseManager", 1, 0, "DataBase", &databaseManager::qmlInstance);
   // qmlRegisterType<databaseManager>("DatabaseManager", 1, 0, "DataBas");
    const QUrl url(QStringLiteral("qrc:/main.qml"));

    QObject::connect(&engine, &QQmlApplicationEngine::objectCreated,
        &app, [url](QObject *obj, const QUrl &objUrl)
    {
            if (!obj && url == objUrl)
                QCoreApplication::exit(-1);
    }, Qt::QueuedConnection);
    engine.load(url);

    return app.exec();
}
