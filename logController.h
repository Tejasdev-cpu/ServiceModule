#ifndef LOGCONTROLLER_H
#define LOGCONTROLLER_H

#include <QObject>

#include "databasemanager.h"


class LogController: public QObject
{
    Q_OBJECT
public:
    databaseManager *objDbMngr;
    QList<logInfo> lstAlarmInfo;

    explicit LogController();

    Q_INVOKABLE void getSystemLogs(QList<logInfo>* lstAlarmInfo);
    Q_INVOKABLE void getAlarmLogs(QList<logInfo>* lstAlarmInfo);
    Q_INVOKABLE void getSystemBom(QList<logInfo>* lstAlarmInfo);
    Q_INVOKABLE void getSystemEvent(QList<logInfo>* lstAlarmInfo);




public slots:
    void getData( QList<logInfo>* lstAlarmInfo);
};

#endif // LOGCONTROLLER_H
