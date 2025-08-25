#include <QFuture>
//#include <QtConcurrent>

#include "logController.h"
#include "qdebug.h"
#include "databasemanager.h"

LogController::LogController()
{

}

void LogController::getSystemLogs(QList<logInfo>* lstAlarmInfo)
{
    qDebug() << "LogController::getSystemLogs";

    objDbMngr = databaseManager::instance();
    objDbMngr->getSystemLogData(lstAlarmInfo);

    qDebug() << "LogController::getSystemLogs-End";
}
void LogController::getSystemBom(QList<logInfo>* lstAlarmInfo)
{
    qDebug() << "LogController::getSystemLogs";

    objDbMngr = databaseManager::instance();
    objDbMngr->getProductData(lstAlarmInfo);

    qDebug() << "LogController::getSystemLogs-End";
}

void LogController::getAlarmLogs( QList<logInfo>* lst_logAlarmData )
{
    qDebug() << "LogController::getAlarmLogs";
    objDbMngr = databaseManager::instance();
    objDbMngr->getSystemLogData(lst_logAlarmData);
}



//make changes in eventlogtablemodel as getSystemEvent in place of getSystemLogs first in db of event report make changes it need breath table which is not present
    void LogController::getSystemEvent(QList<logInfo>* lstAlarmInfo)
{
    qDebug() << "LogController::getSystemLogs";

    objDbMngr = databaseManager::instance();
    objDbMngr->getHourSystemLogData(lstAlarmInfo);

    qDebug() << "LogController::getSystemLogs-End";
}
void LogController::getData( QList<logInfo>* lstAlarmInfo )
{
    qDebug() << "LogController::getData";
    objDbMngr = databaseManager::instance();
    objDbMngr->getHourSystemLogData(lstAlarmInfo);
}
